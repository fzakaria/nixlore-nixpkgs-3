From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: use clang for C compiler on Darwin
Date: Tue, 28 Apr 2020 17:28:03 +0000
Message-ID: <86223.rc416793804@nixpkgs.nixlore.dev>
In-Reply-To: <86223.patch.0de627500317@nixpkgs.nixlore.dev>
References: <86223@nixpkgs.nixlore.dev> <86223.patch.0de627500317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86223#discussion_r416793804
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -14,15 +14,18 @@ self: super: let
> [...]
>    inherit (super) makeSetupHook;
>  
>    # Best effort static binaries. Will still be linked to libSystem,
>    # but more portable than Nix store binaries.
> -  makeStaticDarwin = stdenv: stdenv // {
> +  makeStaticDarwin = stdenv_: let stdenv = stdenv_.override {
> +    # extraBuildInputs are dropped in cross.nix, but darwin still needs them
> +    extraBuildInputs = [ self.buildPackages.darwin.CF ];

This probably just works in native compilation
