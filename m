From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Sun, 25 Aug 2019 23:34:02 +0000
Message-ID: <67466.rc317419562@nixpkgs.nixlore.dev>
In-Reply-To: <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317419562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> -      ++ (pkgs.gnome3.removePackagesByName pkgs.gnome3.optionalPackages config.environment.gnome3.excludePackages) ++ [
> -      pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
> -    ];
> -
> -    # Use the correct gnome3 packageSet
> -    networking.networkmanager.basePackages =
> -      { inherit (pkgs) networkmanager modemmanager wpa_supplicant crda;
> +      environment.extraInit = ''

Add a comment mentioning that `sessionPath` is hideous impurity and it should drop dead.
