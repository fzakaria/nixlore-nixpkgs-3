From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_gnome-photos:_3.32.0_=E2=86=92_3.32.1?=
Date: Fri, 23 Aug 2019 04:35:33 +0000
Message-ID: <67318.rc316971409@nixpkgs.nixlore.dev>
In-Reply-To: <67318.patch.c6eb691fb8cd@nixpkgs.nixlore.dev>
References: <67318@nixpkgs.nixlore.dev> <67318.patch.c6eb691fb8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67318#discussion_r316971409
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-photos.nix b/nixos/tests/gnome-photos.nix
> @@ -0,0 +1,24 @@
> [...]
> +    environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
> +    services.dbus.packages = with pkgs; [ gnome-photos ];
> +  };
> +
> +  testScript = ''
> +    $machine->waitForX;
> +    # dogtail needs accessibility enabled
> +    $machine->succeed("env GIO_EXTRA_MODULES='${lib.getLib pkgs.gnome3.dconf}/lib/gio/modules' XDG_DATA_DIRS='${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}' ${pkgs.glib.bin}/bin/gsettings set org.gnome.desktop.interface toolkit-accessibility true 2>&1");

Can you make `let` the environment variables string into the `testScript` so it's clearer to read?
