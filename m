From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Mon, 23 May 2022 13:55:15 +0000
Message-ID: <38552.c1134710898@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-1134710898
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes. my point is, it works without patching nixpkgs

i guess that OP's `overrideCC` is wrong

```nix
{
  # OP -> linking errors
  stdenv = super.overrideCC nixpkgs.stdenv nixpkgs.gcc48;

  # works
  stdenv = gccStdenv;

  # maybe works
  stdenv = gcc48Stdenv;
  gcc48Stdenv = overrideCC gccStdenv buildPackages.gcc48;

  # all-packages.nix
  gcc8Stdenv = overrideCC gccStdenv buildPackages.gcc8;
  gccStdenv =
    if stdenv.cc.isGNU
    then stdenv
    else stdenv.override {
      cc = buildPackages.gcc;
      allowedRequisites = null;
      # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
      # clang's internal assembler).
      extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
    };
```
