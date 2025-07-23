From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce: "Don't show this message again" not working
Date: Wed, 23 Jul 2025 03:04:10 +0000
Message-ID: <32894.c3105506385@nixpkgs.nixlore.dev>
In-Reply-To: <32894@nixpkgs.nixlore.dev>
References: <32894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32894#issuecomment-3105506385
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for notifying that this still is an issue!

If I had to guess, the problem is that [`networkmanagerapplet`](https://github.com/NixOS/nixpkgs/blob/25.05/pkgs/by-name/ne/networkmanagerapplet/package.nix) can't find `libnma`'s [`org.gnome.nm-applet.gschema.xml`](https://github.com/GNOME/libnma/blob/1.10.6/org.gnome.nm-applet.gschema.xml.in); doesn't have to do with Xfce per se.
