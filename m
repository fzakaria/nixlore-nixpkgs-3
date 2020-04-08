From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi-call: switch to nix-community fork
Date: Wed, 08 Apr 2020 11:17:26 +0000
Message-ID: <84597.rc405447751@nixpkgs.nixlore.dev>
In-Reply-To: <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
References: <84597@nixpkgs.nixlore.dev> <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84597#discussion_r405447751
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
> @@ -1,43 +1,32 @@
> -{ stdenv, fetchgit, fetchpatch, kernel }:
> +{ stdenv, fetchFromGitHub, fetchpatch, kernel }:
>  
>  stdenv.mkDerivation {

need `rec` here if `src` is used in `meta`
