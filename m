From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 15:36:57 +0000
Message-ID: <54817.rc251466941@nixpkgs.nixlore.dev>
In-Reply-To: <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
References: <54817@nixpkgs.nixlore.dev> <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817#discussion_r251466941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -1,7 +1,16 @@
> [...]
> +
> +# Native dependencies
>  , python, gtk3, gobject-introspection
> -, nbxmpp, pyasn1, pygobject3, gnome3, dbus-python, pillow
> +
> +# Python dependencies
> +, nbxmpp, pyasn1, pygobject3, gnome3, dbus-python, pillow, cssutils
> +, precis-i18n, keyring

Would you mind getting rid of `python3Packages.callPackage` in `all-packages.nix` and specifying `python3` as argument instead?
