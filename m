From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zbar: clean up
Date: Tue, 10 Sep 2019 03:44:19 +0000
Message-ID: <68389.rc322541113@nixpkgs.nixlore.dev>
In-Reply-To: <68389.patch.2eb7541b1acf@nixpkgs.nixlore.dev>
References: <68389@nixpkgs.nixlore.dev> <68389.patch.2eb7541b1acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68389#discussion_r322541113
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -1,43 +1,76 @@
> [...]
> +    imagemagickBig
> +    libX11
> +  ] ++ lib.optionals enableDbus [
> +    dbus
> +  ] ++ lib.optionals enableVideo [
> +    libv4l
> +    gtk3
> +    qt5.qtbase

Shouldn't this be called with `libsForQt5.callPackage` and then use the qt packages in scope? (no qt5.*)
