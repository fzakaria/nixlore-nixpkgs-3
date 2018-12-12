From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Wed, 12 Dec 2018 23:00:01 +0000
Message-ID: <48519.rc241217093@nixpkgs.nixlore.dev>
In-Reply-To: <48519.patch.1b5de09e7f10@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev> <48519.patch.1b5de09e7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#discussion_r241217093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -28,15 +30,16 @@ in stdenv.mkDerivation {
> [...]
> +    bash-completion cairo freetype fontconfig pango
>    ];
>  
>    LC_ALL = "en_US.UTF-8"; # For po/make-images
>  
>    patches = [
>      ./fix-paths.patch
> +    ./add-option-for-installation-sysconfdir.patch

I brought this patch in tree because, IIRC, the url before wouldn't have been stable.
