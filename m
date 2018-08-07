From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 15:16:10 +0000
Message-ID: <44621.rc208272759@nixpkgs.nixlore.dev>
In-Reply-To: <44621@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208272759
X-GitHub-Login: dezgeg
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

This was fixed another way in master.
