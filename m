From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Thu, 14 Apr 2016 23:28:58 +0000
Message-ID: <14664.c210201960@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-210201960
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things have further deteriorated on nixpkgs master:

```
~/nixpkgs$ nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l  --show-trace
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘build’ at pkgs/stdenv/linux/make-bootstrap-tools-cross.nix:122:7:
while evaluating the attribute ‘buildInputs’ of the derivation ‘glibc-2.23-armv7l-unknown-linux-gnueabi’ at pkgs/development/libraries/glibc/common.nix:139:3:
while evaluating the attribute ‘gcc’ of the derivation ‘gcc-cross-wrapper’ at pkgs/build-support/gcc-cross-wrapper/default.nix:51:3:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘gcc-5.3.0-armv7l-unknown-linux-gnueabi-stage-static’ at pkgs/development/compilers/gcc/5/default.nix:209:3:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘gettext-0.19.7’ at pkgs/development/libraries/gettext/default.nix:4:3:
infinite recursion encountered, at undefined position
```

Something to do with the change to the import line, probably for the closure-size patches. I'm at a real loss here. I'd like to improve this build script, but I'm blocked.
