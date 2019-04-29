From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codimd: 1.2.0 -> 1.4.0, repackage using yarn2nix-moretea
Date: Mon, 29 Apr 2019 15:55:50 +0000
Message-ID: <60429.patch.cee4d964a7ad@nixpkgs.nixlore.dev>
In-Reply-To: <60429@nixpkgs.nixlore.dev>
References: <60429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60429/commits/cee4d964a7ade77298f76c1a38318e0279919a90
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/codimd/CodeMirror/default.nix    |    46 -
 .../web-apps/codimd/CodeMirror/deps.json      |     8 -
 .../web-apps/codimd/CodeMirror/generate.sh    |     7 -
 .../codimd/CodeMirror/node-packages.nix       |  1481 --
 .../web-apps/codimd/CodeMirror/node.nix       |    17 -
 pkgs/servers/web-apps/codimd/default.nix      |   233 +-
 pkgs/servers/web-apps/codimd/deps.json        |   149 -
 pkgs/servers/web-apps/codimd/generate.sh      |     7 -
 .../codimd/js-sequence-diagrams/default.nix   |    33 -
 .../servers/web-apps/codimd/node-packages.nix | 18775 ----------------
 pkgs/servers/web-apps/codimd/node.nix         |    17 -
 pkgs/servers/web-apps/codimd/package.json     |   211 +
 pkgs/servers/web-apps/codimd/yarn.lock        | 10951 +++++++++
 pkgs/servers/web-apps/codimd/yarn.nix         | 12109 ++++++++++
 pkgs/top-level/all-packages.nix               |     8 +-
 15 files changed, 23337 insertions(+), 20715 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/deps.json
 delete mode 100755 pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/deps.json
 delete mode 100755 pkgs/servers/web-apps/codimd/generate.sh
 delete mode 100644 pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/node-packages.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/node.nix
 create mode 100644 pkgs/servers/web-apps/codimd/package.json
 create mode 100644 pkgs/servers/web-apps/codimd/yarn.lock
 create mode 100644 pkgs/servers/web-apps/codimd/yarn.nix

[nixlore: this patch is 1654060 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/default.nix b/pkgs/servers/web-apps/codimd/CodeMirror/default.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/deps.json b/pkgs/servers/web-apps/codimd/CodeMirror/deps.json
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh b/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node.nix
diff --git a/pkgs/servers/web-apps/codimd/default.nix b/pkgs/servers/web-apps/codimd/default.nix
diff --git a/pkgs/servers/web-apps/codimd/deps.json b/pkgs/servers/web-apps/codimd/deps.json
diff --git a/pkgs/servers/web-apps/codimd/generate.sh b/pkgs/servers/web-apps/codimd/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix b/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
diff --git a/pkgs/servers/web-apps/codimd/node-packages.nix b/pkgs/servers/web-apps/codimd/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/node.nix b/pkgs/servers/web-apps/codimd/node.nix
diff --git a/pkgs/servers/web-apps/codimd/package.json b/pkgs/servers/web-apps/codimd/package.json
diff --git a/pkgs/servers/web-apps/codimd/yarn.lock b/pkgs/servers/web-apps/codimd/yarn.lock
diff --git a/pkgs/servers/web-apps/codimd/yarn.nix b/pkgs/servers/web-apps/codimd/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cee4d964a7ade77298f76c1a38318e0279919a90.patch
