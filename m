From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 16:41:52 +0000
Message-ID: <17902.c242786765@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242786765
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did inspect the config.log file. It seems the problem stems from the following:
The configurePhase calls:
`python3-config --ldflags`, which returns:
`'-lpython3.5m -ldl -lncurses -framework CoreFoundation -Wl,-stack_size,1000000 -framework CoreFoundation'`
Then it tries to link a program with those libraries and fails in finding ncurses:

```
configure:13593: checking for libraries required to embed python
configure:13629: clang -o conftest -g -O2   conftest.c  -lpython3.5m -ldl -lncurses -framework CoreFoundation -Wl,-stack_size,1000000 -framework CoreFoundation >&5
ld: library not found for -lncurses
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```

So should ncurses be a `propagatedBuildInput` of python? Or should we just patch the `configure.ac` to trust us what we are doing? How do you usually solve stuff in nix where an installer says: "I want to have all the dependencies of one of my dependencies!"
