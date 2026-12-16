From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Wed, 16 Dec 2026 23:17:04 +0000
Message-ID: <508831.c7788952490@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-7788952490
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This boils down to cosmic selecting the first backgrounds folder in `$XDG_DATA_DIRS`. At least on my system that's `/etc/profiles/per-user/$USER/share/backgrounds` which is empty instead of `/run/current-system/sw/share/backgrounds` which isn't.

Since `/etc/profiles/per-user/$USER/share/backgrounds` is the first backgrounds folder in `$XDG_DATA_DIRS` on my system I was actually able to fix it by adding
```nix
  users.users.<name>.packages = [
    pkgs.cosmic-wallpapers
  ];
```
to my config.
