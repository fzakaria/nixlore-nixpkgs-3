From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Wed, 05 Dec 2018 17:18:21 +0000
Message-ID: <36122.rc239159243@nixpkgs.nixlore.dev>
In-Reply-To: <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r239159243
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/python-eduvpn-client/default.nix b/pkgs/tools/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # Non-Python Dependencies
> +    gdk_pixbuf gobjectIntrospection gtk3 libnotify networkmanager_openvpn
> +    # Python Dependencies
> +    configparser dateutil dbus-python future pygobject3 pynacl requests
> +    requests_oauthlib six repoze_lru pillow qrcode pytestrunner
> +    ];
> +
> +  # Checks need X environment

Providing a headless X11 environment shouldn't be a problem. For me it seems to require networkmanager first:
```
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.NetworkManager was not provided by any .service files
```
