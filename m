From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos.tests.keymap: use new name of the colemak/en-latin9 keymap
Date: Tue, 20 Nov 2018 03:18:40 +0000
Message-ID: <50823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50823
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit f1987fb58f57828944ca822bbb39b3de87f01863 renamed colemak/en-latin9 to
colemak/colemak, but the keymap test wasn't adjusted to refer to the new path.

###### Motivation for this change

Tests regressed on 2018-10-19: https://hydra.nixos.org/build/83028812

Locally reproduced with `nix-build '<nixpkgs/nixos/release-combined.nix>' -A nixos.tests.keymap.colemak.x86_64-linux` -- fails on master, passes with this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50823
base-commit: a041dc8ab71fc8f68dbee689453c1087ab424210
