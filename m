From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Sun, 29 Jul 2018 08:51:47 +0000
Message-ID: <39057.c408661932@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-408661932
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another `icon-theme.cache` conflict (tested e46e7f44c22fcf328d62c10152926852e6e4b896):

```
# nix-env -iA nixpkgs.xfce4-13
[...]
installing 'xfdesktop-4.13.2'
installing 'xfwm4-4.13.0'
building '/nix/store/h40l1g6cnb5q20w6rfd1cdy9l3ff7x4k-user-environment.drv'...
error: packages '/nix/store/15bjaxkc6w0fy65vd216bv3rb0ni8dcl-exo-0.12.2/share/icons/hicolor/icon-theme.cache' and '/nix/store/09qqpp5b6kd6a0x9m435a4asl67vfr2g-libxfce4ui-4.13.4/share/icons/hicolor/icon-theme.cache' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/h40l1g6cnb5q20w6rfd1cdy9l3ff7x4k-user-environment.drv' failed with exit code 1
error: build of '/nix/store/h40l1g6cnb5q20w6rfd1cdy9l3ff7x4k-user-environment.drv' failed
```
