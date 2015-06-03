From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild should use nix.* options when building nixpkgs
Date: Wed, 03 Jun 2015 22:16:26 +0000
Message-ID: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `nixos-rebuild` puts them into `/etc/nix/nix.conf` for nix's next invocation. For most of the options, this is fine (if sub-optimal), but for the chroot options (`buildUseChroot` and `chrootDirs`) these options make another build of nixpkgs necessary (using `--option` for `nixos-rebuild` _should_ work, but it didn't). This recently bit me in #2387.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8160
