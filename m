From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible error following multiple relative symlinks from /etc
Date: Thu, 28 Feb 2019 02:46:18 +0000
Message-ID: <56278.c468115299@nixpkgs.nixlore.dev>
In-Reply-To: <56278@nixpkgs.nixlore.dev>
References: <56278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56278#issuecomment-468115299
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing some possibly related behaviour here when doing ```nixos-rebuild``` as well on latest unstable:
```
duplicate entry X11/xkb -> /nix/store/kv54wh70md6cv30f9dj91g600lkg01md-xkeyboard-config-2.24/etc/X11/xkb
mismatched duplicate entry ../../../kv54wh70md6cv30f9dj91g600lkg01md-xkeyboard-config-2.24/share/X11/xkb <-> /nix/store/kv54wh70md6cv30f9dj91g600lkg01md-xkeyboard-config-2.24/etc/X11/xkb
builder for '/nix/store/nx29bx0mbp0bmp0g8pi834a3x43rds2h-etc.drv' failed with exit code 1
```
It's not a duplicate entry as those are the same.
