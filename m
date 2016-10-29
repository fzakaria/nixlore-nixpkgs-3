From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Sat, 29 Oct 2016 18:25:45 +0000
Message-ID: <11762.c257107607@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-257107607
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this with one of my own projects.  It's trivial for me to reproduce:

test.rsp: `test.cpp`
test.cpp: `int main() { return 0; }`

```
$ g++ test.cpp
$ ./a.out
$ g++ @test.rsp
$ ./a.out
./a.out: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

In the second case the RPATH is missing as you described.

Before I get into fixing it, has anyone done any work on it?  I'll probably just start with unpacking the response files into `params` in `ld-wrapper.sh` (then probably move it into utils) unless you have a better idea.  I don't see anything in there that looks like it's meant to handle @.
