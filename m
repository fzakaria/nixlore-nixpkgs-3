From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi-call: switch to nix-community fork
Date: Wed, 08 Apr 2020 13:58:18 +0000
Message-ID: <84597.rc405546125@nixpkgs.nixlore.dev>
In-Reply-To: <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
References: <84597@nixpkgs.nixlore.dev> <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84597#discussion_r405546125
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
> @@ -1,43 +1,32 @@
> -{ stdenv, fetchgit, fetchpatch, kernel }:
> +{ stdenv, fetchFromGitHub, kernel }:
>  
> -stdenv.mkDerivation {
> -  name = "acpi-call-${kernel.version}";
> +stdenv.mkDerivation rec {
> +  name = "acpi-call-2020-04-07-${kernel.version}";

Why should we change the name of it?
