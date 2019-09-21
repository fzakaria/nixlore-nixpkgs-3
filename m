From: "Riley Inman" <rileyminman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] iosevka: Merge node dependencies into nodePackages
Date: Sat, 21 Sep 2019 17:05:33 +0000
Message-ID: <69219.patch.64accf2edf17@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219/commits/64accf2edf17efc6854792524557edc4f0f59b5f
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix           |   20 +-
 pkgs/data/fonts/iosevka/generate.sh           |   10 -
 .../fonts/iosevka/node-packages-generated.nix | 3761 -----------------
 pkgs/data/fonts/iosevka/node-packages.json    |    3 -
 pkgs/data/fonts/iosevka/node-packages.nix     |   17 -
 pkgs/data/fonts/iosevka/package.json          |   26 +
 .../node-packages/node-packages-v10.json      |    1 +
 .../node-packages/node-packages-v10.nix       | 1869 ++++++--
 .../node-packages/node-packages-v12.nix       |   20 +-
 9 files changed, 1468 insertions(+), 4259 deletions(-)
 delete mode 100755 pkgs/data/fonts/iosevka/generate.sh
 delete mode 100644 pkgs/data/fonts/iosevka/node-packages-generated.nix
 delete mode 100644 pkgs/data/fonts/iosevka/node-packages.json
 delete mode 100644 pkgs/data/fonts/iosevka/node-packages.nix
 create mode 100644 pkgs/data/fonts/iosevka/package.json

[nixlore: this patch is 278167 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
diff --git a/pkgs/data/fonts/iosevka/generate.sh b/pkgs/data/fonts/iosevka/generate.sh
diff --git a/pkgs/data/fonts/iosevka/node-packages-generated.nix b/pkgs/data/fonts/iosevka/node-packages-generated.nix
diff --git a/pkgs/data/fonts/iosevka/node-packages.json b/pkgs/data/fonts/iosevka/node-packages.json
diff --git a/pkgs/data/fonts/iosevka/node-packages.nix b/pkgs/data/fonts/iosevka/node-packages.nix
diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/64accf2edf17efc6854792524557edc4f0f59b5f.patch
