From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/top-level: attrs -> attrsOf for system.build
Date: Sat, 15 Feb 2020 03:59:10 +0000
Message-ID: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/62856

But to make it work I've chosen to extract `system.build.fileSystems` into separate option. Let me know if making `with types; lazyAttrsOf unspecified` is more favorable.

EDIT: this is now changed to `attrsOf unspecified`, due to manual present in `system.build`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80162
base-commit: afc321fa914323ab611885946a9442477dabb05b
