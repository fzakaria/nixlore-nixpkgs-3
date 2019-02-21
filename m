From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 17:13:07 +0000
Message-ID: <51733.rc259028088@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259028088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, fetchFromGitHub, fetchurl, libelf, libcap, libseccomp }:
> +
> +with lib; let
> +
> +  nvidia-modprobe = fetchurl {
> +    url = "https://github.com/NVIDIA/nvidia-modprobe/archive/396.51.tar.gz";

You should parametrize this file by the nvidia version "396.51". It would be very easy to forget to update these numbers later down the file.
