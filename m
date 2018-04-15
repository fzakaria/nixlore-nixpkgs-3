From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Sun, 15 Apr 2018 18:33:12 +0000
Message-ID: <38826.rc181592407@nixpkgs.nixlore.dev>
In-Reply-To: <38826.rc181191100@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev> <38826.rc181191100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#discussion_r181592407
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ tcl readline libffi python3 bison flex ];
> +  buildInputs = [ gcc tcl readline libffi python3 bison flex ];

Sorry for the delay. Just adding gcc doesn't work properly so I don't think it's actually needed. But if you don't want to spend more time on this, overriding the stdenv in all-packages.nix is the proper way to use gcc in all platforms.

```nix
{
  foo = callPackage ./foo { stdenv = gccStdenv; };
}
```
