From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 18:29:53 +0000
Message-ID: <79167.rc374265972@nixpkgs.nixlore.dev>
In-Reply-To: <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev> <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#discussion_r374265972
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, lib, fetchurl, makeDesktopItem, dpkg, atk, at_spi2_atk, glib, pango, gdk-pixbuf

```suggestion
{ stdenv, lib, fetchurl, makeDesktopItem, dpkg, atk, at_spi2_atk, glib, pango, gdk-pixbuf
```
for some reason, this can't find at_spi2_atk
```
error: while evaluating 'callPackagesWith' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/lib/customisation.nix:127:36, called from /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/top-level/all-packages.nix:10686:22:
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/applications/misc/todoist-electron/default.nix:1:1 called without required argument 'at_spi2_atk', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/lib/customisation.nix:132:14
```
