From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: should `nixos-rebuild switch` warn instead of silently failing to replace regular files with a symlink?
Date: Mon, 23 Jan 2017 17:06:53 +0000
Message-ID: <22063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22063
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/22062 was caused by `nixos-rebuild switch` silently failing to update `/etc/cups/cupsd.conf`, which (for a trivial, boring reason) was a regular file on my system (as opposed to a Nix-controlled symlink to `/nix/store`), and which, to my demise, I failed to notice.

Such _silent divergences_ from a declaratively stated configuration should be proclaimed, instead of ignored in silence.

There's also an accompanying issue to this (silent overwrites of regular files in `/etc/` by generated symlinks): https://github.com/NixOS/nixpkgs/issues/22005

Therefore, it appears as if there's not even a coherent policy on what happens -- sometimes the regular file silently wins, sometimes it's silently overwritten.

It seems like some design work is due on the combined issue..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22063
