From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Mon, 03 Oct 2016 22:28:02 +0000
Message-ID: <18729.c251245712@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251245712
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, on the other hand if I override CC with CXX, I get a warning that compiling C in C++ mode is somehow deprecated behaviour.

```
clang: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated.
```

Ideally the Cython builder would honor the distinction between CC and CXX, but abusing `clang` to compile C++ seems good enough for me. (Also there are actually a few other pkgs on nixpkgs already using this hack.)
