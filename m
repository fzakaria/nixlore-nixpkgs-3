From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge profiles/graphical.nix & installer/cd-dvd/installation-cd-graphical-base.nix
Date: Mon, 24 Sep 2018 16:04:40 +0000
Message-ID: <47256.c424029923@nixpkgs.nixlore.dev>
In-Reply-To: <47256@nixpkgs.nixlore.dev>
References: <47256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47256#issuecomment-424029923
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment at the top of `installation-cd-graphical-base.nix` says

```
# This module contains the basic configuration for building a graphical NixOS
# installation CD.
```

This was done because duplication across `installation-cd-graphical-gnome.nix` and `installation-cd-graphical-kde.nix` that was only specific to a graphical iso.

The comment at `profiles/graphical.nix` says
```
# This module defines a NixOS configuration with the Plasma 5 desktop.
# It's used by the graphical installation CD.
```
Yet it's only imported like this: `installer/virtualbox-demo.nix` -> `profiles/demo.nix` -> `profiles/graphical.nix`

BTW, if you look deeper they're more cleanups needed.
