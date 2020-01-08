From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Wed, 08 Jan 2020 00:20:59 +0000
Message-ID: <75680.rc364014545@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r364014545
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gtk3
> +
> +    # other
> +
> +    dbus-glib
> +
> +    # bindings
> +    # (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))

I think these don't need to be included in a comment because they aren't used/needed?
`rg python+` returns the stuff at https://github.com/linuxmint/cjs/tree/master/tools, and that's not even installed.
