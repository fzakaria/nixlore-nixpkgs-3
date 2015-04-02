From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.5 cannot find C++ header files
Date: Thu, 02 Apr 2015 22:17:59 +0000
Message-ID: <6834.c89061015@nixpkgs.nixlore.dev>
In-Reply-To: <6834@nixpkgs.nixlore.dev>
References: <6834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6834#issuecomment-89061015
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invoking `clang++` from the nix store won't bring in all the headers and libraries you need. You either need to create a derivation for your test program, or write a short `shell.nix` file in your source directory with something like the following:
```
with import <nixpkgs> {}; {
  testEnv = stdenv.mkDerivation {
    name = "test";
  }
}
```
and then use the `nix-shell` command. Now you should be able to just run
```
clang++ hello.cpp
```
