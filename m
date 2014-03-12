From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GIO_EXTRA_MODULES option as a list of paths
Date: Wed, 12 Mar 2014 22:43:40 +0000
Message-ID: <1929.c37478435@nixpkgs.nixlore.dev>
In-Reply-To: <1929@nixpkgs.nixlore.dev>
References: <1929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1929#issuecomment-37478435
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue with the current setup is that one cannot install both Xfce4 and GNOME3:

```
services.xserver.desktopManager.xfce.enable = true;
services.xserver.desktopManager.gnome3.enable = true;
```

gives the error:

```
error: user-thrown exception: The option `environment.variables.GIO_EXTRA_MODULES' is defined multiple times, in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/xfce.nix'.
```

I think this is a bug that may be fixed with this PR.
