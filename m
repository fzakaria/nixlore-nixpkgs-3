From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: switch to 12
Date: Wed, 22 Apr 2020 11:39:27 +0000
Message-ID: <85764.patch.dff6cc0e51f8@nixpkgs.nixlore.dev>
In-Reply-To: <85764@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764/commits/dff6cc0e51f87233fd58020d513059a44c9adee6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/node.section.md      |     8 +-
 .../mobile/titaniumenv/default.nix            |     2 +-
 .../development/node-packages/default-v10.nix |   129 -
 .../development/node-packages/default-v12.nix |   115 +-
 pkgs/development/node-packages/generate.sh    |     2 +-
 .../node-packages/node-packages-v10.json      |   204 -
 .../node-packages/node-packages-v10.nix       | 87927 ----------------
 .../node-packages/node-packages-v12.json      |   198 +-
 .../node-packages/node-packages-v12.nix       | 85705 ++++++++++++++-
 .../node-packages/node-packages-v13.nix       |    34 +-
 .../tools/documentation/antora/default.nix    |     6 +-
 .../rust-analyzer/default.nix                 |     4 +-
 pkgs/top-level/all-packages.nix               |     8 +-
 13 files changed, 83940 insertions(+), 90402 deletions(-)
 delete mode 100644 pkgs/development/node-packages/default-v10.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v10.json
 delete mode 100644 pkgs/development/node-packages/node-packages-v10.nix

[nixlore: this patch is 6238854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/node.section.md b/doc/languages-frameworks/node.section.md
diff --git a/pkgs/development/mobile/titaniumenv/default.nix b/pkgs/development/mobile/titaniumenv/default.nix
diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
diff --git a/pkgs/development/node-packages/default-v12.nix b/pkgs/development/node-packages/default-v12.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.json b/pkgs/development/node-packages/node-packages-v12.json
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/development/tools/documentation/antora/default.nix b/pkgs/development/tools/documentation/antora/default.nix
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dff6cc0e51f87233fd58020d513059a44c9adee6.patch
