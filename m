From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sat, 18 Jan 2020 13:13:31 +0000
Message-ID: <75680.rc368226419@nixpkgs.nixlore.dev>
In-Reply-To: <75680.rc364016149@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.rc364016149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368226419
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    dbus-glib
> +
> +    # bindings
> +    # (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
> +    gnome3.caribou
> +    keybinder3
> +    upower
> +    xapps

When a .js file does things like `require("xapps")` it complains that it's typelib can't be found

Though I don't know if the typelibs should be added here or wrapped/added via env in another package
