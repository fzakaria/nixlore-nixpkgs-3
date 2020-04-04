From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] generate nodePackages separately from others
Date: Sat, 04 Apr 2020 01:11:56 +0000
Message-ID: <84225.patch.9a01f88bf55f@nixpkgs.nixlore.dev>
In-Reply-To: <84225@nixpkgs.nixlore.dev>
References: <84225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84225/commits/9a01f88bf55f6c3cba1ae4f073eb99c4729ba6d8
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also update vim plugins
---
 pkgs/misc/vim-plugins/composition.nix    |    17 +
 pkgs/misc/vim-plugins/default.nix        |    12 +-
 pkgs/misc/vim-plugins/generate.sh        |     9 +
 pkgs/misc/vim-plugins/generated.nix      |    34 +-
 pkgs/misc/vim-plugins/node-env.nix       |   540 +
 pkgs/misc/vim-plugins/node-packages.json |    32 +
 pkgs/misc/vim-plugins/node-packages.nix  | 11764 +++++++++++++++++++++
 pkgs/misc/vim-plugins/overrides.nix      |    13 -
 pkgs/misc/vim-plugins/update.py          |    37 +-
 pkgs/misc/vim-plugins/vim-plugin-names   |     2 +
 10 files changed, 12422 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/misc/vim-plugins/composition.nix
 create mode 100755 pkgs/misc/vim-plugins/generate.sh
 create mode 100644 pkgs/misc/vim-plugins/node-env.nix
 create mode 100644 pkgs/misc/vim-plugins/node-packages.json
 create mode 100644 pkgs/misc/vim-plugins/node-packages.nix

[nixlore: this patch is 460942 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/misc/vim-plugins/composition.nix b/pkgs/misc/vim-plugins/composition.nix
diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
diff --git a/pkgs/misc/vim-plugins/generate.sh b/pkgs/misc/vim-plugins/generate.sh
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
diff --git a/pkgs/misc/vim-plugins/node-env.nix b/pkgs/misc/vim-plugins/node-env.nix
diff --git a/pkgs/misc/vim-plugins/node-packages.json b/pkgs/misc/vim-plugins/node-packages.json
diff --git a/pkgs/misc/vim-plugins/node-packages.nix b/pkgs/misc/vim-plugins/node-packages.nix
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names

The whole patch: https://github.com/NixOS/nixpkgs/commit/9a01f88bf55f6c3cba1ae4f073eb99c4729ba6d8.patch
