From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan: enable charon-systemd
Date: Sat, 14 Jan 2017 00:10:58 +0000
Message-ID: <21872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21872
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble getting my StrongSwan VPN to start reliably. My issue is described in detail on the StrongSwan mailing list:

https://lists.strongswan.org/pipermail/users/2017-January/010359.html

The proposed solution is to switch from the `charon` daemon and the `ipsec` tool to `charon-systemd` and the `swanctl` tool. This patch adds support for `charon-systemd` and makes sure that `swanctl` reads its configuration files from `/etc/swanctl` instead of from `$out/etc/swanctl` which is in the unmodifiable nix store. 

I hope to add a subsequent patch with a corresponding NixOS module.

Also see: https://wiki.strongswan.org/projects/strongswan/wiki/Charon-systemd

It would be really ideal if this and the last two commits on `strongswan/default.nix` ( namely: https://github.com/NixOS/nixpkgs/commit/c38b4da9946b32267301ccf352731ed2d80cc2f6 and https://github.com/NixOS/nixpkgs/commit/9c61571f1a4119689d001bf1902869ca12f1c0b3) could be merged in `release-16.09`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21872
base-commit: 89dfe67f81addb0ffacbfa14079579c24c2a4530
