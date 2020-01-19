From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Sun, 19 Jan 2020 23:24:40 +0000
Message-ID: <78051.rc368332142@nixpkgs.nixlore.dev>
In-Reply-To: <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368332142
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    wrapGAppsHook
> +    pkgconfig
> +    gnome3.gnome-common
> +    glib
> +    gnome-doc-utils
> +    intltool
> +    gtk3
> +    # at-spi2 needs dbus to be recognized by pkg-config

Yep, glib and dbus are in Requires
```
Requires: dbus-1 glib-2.0
```

So we should have those as `propagatedBuildInputs` in `at-spi-core`
