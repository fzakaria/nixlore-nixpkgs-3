From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter*, cogl: remove unused versions
Date: Sun, 25 Sep 2016 16:30:03 +0000
Message-ID: <18955.c249431315@nixpkgs.nixlore.dev>
In-Reply-To: <18955@nixpkgs.nixlore.dev>
References: <18955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18955#issuecomment-249431315
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman from the travis log:

```
Building in /run/user/1000/nox-review-yi1l_364: gnome3.gnome-contacts clutter-gst gnome3.gnome-maps libmx gnome3.libchamplain finalterm clutter_gtk libchamplain gthumb pinpoint
these derivations will be built:
  /nix/store/0yqn6fs63c8c0nkc9x7wvg0ffdmhly4j-webkitgtk-2.12.4.drv
  /nix/store/fz5g3frxiwd9nj0ia5qf6v31zq8fg0gp-gnome-online-accounts-3.20.3.drv
  /nix/store/65shyr46hb4xkc55yw9wc3zljchydmrs-gfbgraph-0.2.2.drv
  /nix/store/82k9cd3vdpzi6l9kawp6nh4n5nbhdikd-libchamplain-0.12.14.drv
  /nix/store/nyw77pv10xhm3zq7s229kaizk9qb5wpa-libgdata-0.17.4.drv
  /nix/store/m7bqyb8av7dlhj62svgwr0g2xdg883bh-evolution-data-server-3.20.5.drv
  /nix/store/dqy92vn3bdll0imw7j5mzxas56wzqhk7-folks-0.11.0.drv
  /nix/store/g5wjv8b6lkcgixva5yybn0flip891927-libmx-1.4.7.drv
  /nix/store/hyry267ba46xz74ch4dblcwbsd22k1fr-keybinder3-0.3.0.drv
  /nix/store/kv5p2ic7qvqb0qyhp1xivbxp5aiz98db-gthumb-3.4.3.drv
  /nix/store/pzl900876grahcr2s1hij4s3ir62hrkr-gnome-themes-standard-3.20.2.drv
  /nix/store/mzd1sh4vw1d02x2613k2hm2dbvb876vg-gnome-contacts-3.20.0.drv
  /nix/store/r27vmsa8zal9dhpsfn6j1bx1sq4yh800-pinpoint-0.1.8.drv
  /nix/store/rf0jh123i3djh98gqfrb8h0gzisskvas-finalterm-git-2014-11-15.drv
  /nix/store/z65h20w7439kn6qsfqxx1fmy8avfr7pv-gnome-maps-3.20.2.drv
```

I recompiled my system and can confirm working:
- contacts
- online-accounts
- pinpoint
- evolution

I'm not certain how to test evolution data server.

gnome-maps does **not** work:

```
(org.gnome.Maps:19878): Gjs-WARNING **: JS ERROR: Error: Requiring WebKit2, version none: Typelib file for namespace 'WebKit2' (any version) not found
@resource:///org/gnome/Maps/js/application.js:29
@resource:///org/gnome/Maps/js/main.js:43
start@resource:///org/gnome/gjs/modules/package.js:176
@/nix/store/3c8w5wz3niv2hns50bphcwhlp2p7d6jr-gnome-maps-3.20.2/bin/.gnome-maps-wrapped:5
```

but this is already happening on the commit I based my work on, so I believe this is unrelated.
Edit: it's already [reported](https://github.com/NixOS/nixpkgs/issues/17143)

Anything else I should verify?
