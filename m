From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig ignoring fonts installed with nix-env
Date: Sat, 13 Jun 2015 00:11:17 +0000
Message-ID: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Not on NixOS.)

I’m not really sure why but, well, fontconfig ignores my `~/.nix-profile/share/fonts`.
``` Console
› /nix/store/bc3sk492zcv744qfj8nnrlbw9yl6gmnk-fontconfig-2.11.1/bin/fc-cache -v | grep nix-profile
›
```
even though its config tells it to look there:
``` Console
› cat /nix/store/bc3sk492zcv744qfj8nnrlbw9yl6gmnk-fontconfig-2.11.1/etc/fonts/fonts.conf | grep nix-profile                                                                               <1>
<dir>~/.nix-profile/lib/X11/fonts</dir><dir>~/.nix-profile/share/fonts</dir><dir>/nix/var/nix/profiles/default/lib/X11/fonts</dir><dir>/nix/var/nix/profiles/default/share/fonts</dir></fontconfig>
```
Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8318
