From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 22 Feb 2019 11:52:32 +0000
Message-ID: <51733.rc259312079@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259312079
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, lib, fetchFromGitHub, libelf, libcap, libseccomp }:
> +
> +with lib; let
> +
> +  modp-ver = "396.51";

Actually, another thing regarding this: Doesn't this imply that this PR will only work for the 396.51 driver? Ideally we would somehow condition this on what the user uses in their NixOS system.
