From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Replace npm2nix generated package set by a node2nix generated package set
Date: Wed, 31 Aug 2016 10:41:00 +0000
Message-ID: <18151.patch.c1b258b656f2@nixpkgs.nixlore.dev>
In-Reply-To: <18151@nixpkgs.nixlore.dev>
References: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151/commits/c1b258b656f2a17652ced201ba2b60ac5599d2f8
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/README         |    13 +
 .../node-packages/composition-v4.nix          |    16 +
 .../node-packages/composition-v5.nix          |    16 +
 .../node-packages/default-v0_10.nix           |    33 +
 pkgs/development/node-packages/default-v4.nix |    33 +
 pkgs/development/node-packages/default-v5.nix |    35 +
 pkgs/development/node-packages/default-v6.nix |    35 +
 pkgs/development/node-packages/generate.sh    |     5 +
 pkgs/development/node-packages/node-env.nix   |   292 +
 .../node-packages/node-packages-v4.nix        | 32948 ++++++++++
 .../node-packages/node-packages-v5.nix        | 23935 +++++++
 .../node-packages/node-packages.json          |    54 +
 pkgs/top-level/all-packages.nix               |    18 +-
 pkgs/top-level/node-packages-generated.nix    | 53358 ----------------
 pkgs/top-level/node-packages.json             |   191 -
 pkgs/top-level/node-packages.nix              |   102 -
 16 files changed, 57429 insertions(+), 53655 deletions(-)
 create mode 100644 pkgs/development/node-packages/README
 create mode 100644 pkgs/development/node-packages/composition-v4.nix
 create mode 100644 pkgs/development/node-packages/composition-v5.nix
 create mode 100644 pkgs/development/node-packages/default-v0_10.nix
 create mode 100644 pkgs/development/node-packages/default-v4.nix
 create mode 100644 pkgs/development/node-packages/default-v5.nix
 create mode 100644 pkgs/development/node-packages/default-v6.nix
 create mode 100755 pkgs/development/node-packages/generate.sh
 create mode 100644 pkgs/development/node-packages/node-env.nix
 create mode 100644 pkgs/development/node-packages/node-packages-v4.nix
 create mode 100644 pkgs/development/node-packages/node-packages-v5.nix
 create mode 100644 pkgs/development/node-packages/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages-generated.nix
 delete mode 100644 pkgs/top-level/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages.nix

[nixlore: this patch is 3677690 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/README b/pkgs/development/node-packages/README
diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/composition-v5.nix b/pkgs/development/node-packages/composition-v5.nix
diff --git a/pkgs/development/node-packages/default-v0_10.nix b/pkgs/development/node-packages/default-v0_10.nix
diff --git a/pkgs/development/node-packages/default-v4.nix b/pkgs/development/node-packages/default-v4.nix
diff --git a/pkgs/development/node-packages/default-v5.nix b/pkgs/development/node-packages/default-v5.nix
diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c1b258b656f2a17652ced201ba2b60ac5599d2f8.patch
