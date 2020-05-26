From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Tue, 26 May 2020 17:01:33 +0000
Message-ID: <88783.rc430568848@nixpkgs.nixlore.dev>
In-Reply-To: <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r430568848
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13008,6 +13014,10 @@ in
>    libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
>    libindicator = callPackage ../development/libraries/libindicator { };
>  
> +  libayatana-indicator-gtk2 = libayatana-indicator.override { gtkVersion = "2"; };
> +  libayatana-indicator-gtk3 = libayatana-indicator.override { gtkVersion = "3"; };
> +  libayatana-indicator = callPackage ../development/libraries/libayatana-indicator { };

Same as above: please move the "base" package above the overrides.
