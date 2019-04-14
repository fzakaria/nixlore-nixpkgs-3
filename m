From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: system units picked up from user path and user units picked up from system path
Date: Sun, 14 Apr 2019 13:04:51 +0000
Message-ID: <59473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59473
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There seems to be a bug in the following commit: https://github.com/NixOS/systemd/blob/9e238521511993f5f766310e8d00894b2fe08ce0/src/core/systemd.pc.in#L18-L19

It adds `/nix/var/nix/profiles/default/lib/systemd/user` to the `system` path and `/nix/var/nix/profiles/default/lib/systemd/system` to the `user` path whilst it needs to be the other way around.

Do we even use `/nix/var/nix/profiles/default/lib/systemd` anywhere? Considering this bug has been present for at least 5 years.

Wondering if we can drop this patch entirely. Everything is in `/etc/systemd/system` these days through `environment.etc` if I recall correctly.

cc @Mic92 @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59473
