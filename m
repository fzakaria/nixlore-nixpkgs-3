From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 15:21:50 +0000
Message-ID: <44621.rc208275049@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208272759@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208272759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208275049
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>    # Unpack the debian package
>    unpackCmd = ''
>      if ! [[ "$curSrc" =~ \.deb$ ]]; then return 1; fi
> -    ar -xf "$curSrc"
> +    $AR -xf "$curSrc"

Yea, just rebased and dropped this.
