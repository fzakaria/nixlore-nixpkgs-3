From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Tue, 26 May 2020 17:01:18 +0000
Message-ID: <88783.rc430568733@nixpkgs.nixlore.dev>
In-Reply-To: <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r430568733
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12573,6 +12575,10 @@ in
>    libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
>    libappindicator = callPackage ../development/libraries/libappindicator { };
>  
> +  libayatana-appindicator-gtk2 = libayatana-appindicator.override { gtkVersion = "2"; };
> +  libayatana-appindicator-gtk3 = libayatana-appindicator.override { gtkVersion = "3"; };
> +  libayatana-appindicator = callPackage ../development/libraries/libayatana-appindicator { };

Nit: I think it would make more sense to move the "base" package above the others (despite `libappindicator` not doing that just a few lines above).
