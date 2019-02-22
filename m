From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 22 Feb 2019 12:19:16 +0000
Message-ID: <51733.rc259319015@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc259312079@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc259312079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259319015
X-GitHub-Login: averelld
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

No, thankfully not. This is just nixified from https://github.com/NVIDIA/libnvidia-container/blob/master/mk/nvidia-modprobe.mk#L9 basically. And for me at least that is not the version I'm running at (415.27) and 410 before. I'm assuming they only bump that when the API changes, not sure.
If I could use a fixed version, we wouldn't need anything in /run because it could just be referenced straight from the package. It would make everything much simpler, but then we need several versions of this package, and select those based on kernel/driver versions.
