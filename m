From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rofi-calc: init at 1.6
Date: Sun, 22 Mar 2020 18:03:44 +0000
Message-ID: <83136.rc396123120@nixpkgs.nixlore.dev>
In-Reply-To: <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
References: <83136@nixpkgs.nixlore.dev> <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83136#discussion_r396123120
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -13,11 +13,20 @@ stdenv.mkDerivation {
>      rm $out/bin
>      mkdir $out/bin
>      ln -s ${rofi-unwrapped}/bin/* $out/bin
> +    rm $out/lib

this could be replaced with a symlinkJoin (lookup zathura's wrapper)
