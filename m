From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Don't create /nix/var/nix/{gcroots,per-user}/per-user with 1777 permission
Date: Wed, 09 Oct 2019 18:20:53 +0000
Message-ID: <70874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70874
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, don't create them at all because Nix does that automatically.

Also remove `modules/programs/shell.nix` because everything it did is now done automatically by Nix, and drops Nix 1.x compatibility.

Depends on https://github.com/NixOS/nix/pull/3136.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70874
base-commit: 3ab3614e2be95da22716cdc54b846b38a774efbb
