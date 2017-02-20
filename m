From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Mon, 20 Feb 2017 21:10:38 +0000
Message-ID: <22970.c281182052@nixpkgs.nixlore.dev>
In-Reply-To: <22970@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#issuecomment-281182052
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this on darwin 🎉

```
{ pkgs ? import nixpkgs {}, nixpkgs ? ./. }:

let

  inherit (pkgs) callPackage stdenvAdapters;

  hello = callPackage ./pkgs/applications/misc/hello {
    stdenv = stdenvAdapters.overrideCC pkgs.stdenv pkgs.llvmPackages_40.clang;
  };

in
  hello
```
