From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: anbox: Init
Date: Sat, 16 Jun 2018 00:17:23 +0000
Message-ID: <42076.rc195887054@nixpkgs.nixlore.dev>
In-Reply-To: <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev> <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076#discussion_r195887054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +      ${systemd}/bin/busctl --user call \
> +         org.freedesktop.DBus \
> +         /org/freedesktop/DBus \
> +         org.freedesktop.DBus \
> +         StartServiceByName "su" org.anbox 0
> +
> +      $out/bin/anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity
> +      EOF

You can use makeWrapper both scripts here. It also has a `--run` parameter for the busctl command.
