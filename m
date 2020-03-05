From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Thu, 05 Mar 2020 22:20:41 +0000
Message-ID: <81835.rc388601253@nixpkgs.nixlore.dev>
In-Reply-To: <81835.rc388520807@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.rc388520807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388601253
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  name = "r8125-${kernel.version}-${version}";

Yeah, sounds good.
We might consider using the existing unofficial mirror used by the AUR here https://github.com/ibmibmibm/r8125/ to avoid duplicate effort.
