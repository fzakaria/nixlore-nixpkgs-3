From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: fix PPPD_PATH
Date: Sun, 03 Nov 2019 15:47:51 +0000
Message-ID: <72362.rc341858361@nixpkgs.nixlore.dev>
In-Reply-To: <72362.rc341858324@nixpkgs.nixlore.dev>
References: <72362@nixpkgs.nixlore.dev> <72362.rc341858324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72362#discussion_r341858361
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -61,6 +61,10 @@ in stdenv.mkDerivation rec {
>      # Meson does not support using different directories during build and
>      # for installation like Autotools did with flags passed to make install.
>      ./fix-install-paths.patch
> +
> +    # Fixes https://github.com/NixOS/nixpkgs/issues/72330
> +    # Upstream MR: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/merge_requests/323
> +    ./0001-build-add-PPPD_PATH-to-config.h.meson.patch

Was changing this before you've commented :smile:
