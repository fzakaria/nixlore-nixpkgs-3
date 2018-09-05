From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-artwork: Keeps new wallpaper compatible with old path.
Date: Wed, 05 Sep 2018 00:29:51 +0000
Message-ID: <46074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46074
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:

 * https://github.com/NixOS/nixpkgs/commit/bc5b26b4ab6ddaf8e08acfa7d06a054ddac43358#commitcomment-30385181

cc @grahamc

This will need a backport to 18.09 too.

###### Things done

I have *only* verified the contents of `result` after a `nix-build`
```
~/tmp/nixpkgs/nixpkgs $ ls -l result/share/artwork/gnome/
lrwxrwxrwx 1 root root 133 Dec 31  1969 result/share/artwork/gnome/Gnome_Dark.png -> /nix/store/gzy4psym7619fdjz11ywlllaxfjhzmdl-simple-dark-gray-2018-08-28/share/artwork/gnome/nix-wallpaper-simple-dark-gray_bottom.png
lrwxrwxrwx 1 root root  85 Dec 31  1969 result/share/artwork/gnome/nix-wallpaper-simple-dark-gray_bottom.png -> /nix/store/qb82wpjaf3j6pswhk73rkcd43si2nb1w-nix-wallpaper-simple-dark-gray_bottom.png
```
It is as expected. The symlinks are fine.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46074
base-commit: e9d4bab04458cd03cb9029d2d571c37cc017ffdc
