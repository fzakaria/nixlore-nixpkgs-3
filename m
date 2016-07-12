From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Replace npm2nix generated expressions by node2nix
Date: Tue, 12 Jul 2016 12:58:05 +0000
Message-ID: <16886.patch.c8ccebe8881f@nixpkgs.nixlore.dev>
In-Reply-To: <16886@nixpkgs.nixlore.dev>
References: <16886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16886/commits/c8ccebe8881f5ebb7a697abfa6d38179f0d6a0bf
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/README         |    11 +
 .../node-packages/composition-v0_10.nix       |    16 +
 .../node-packages/composition-v4.nix          |    15 +
 .../node-packages/composition-v5.nix          |    16 +
 .../node-packages/default-v0_10.nix           |    33 +
 pkgs/development/node-packages/default-v4.nix |    33 +
 pkgs/development/node-packages/default-v5.nix |    35 +
 pkgs/development/node-packages/generate.sh    |     5 +
 pkgs/development/node-packages/node-env.nix   |   292 +
 .../node-packages/node-packages-v0_10.nix     | 32727 +++++++++++
 .../node-packages/node-packages-v4.nix        | 32727 +++++++++++
 .../node-packages/node-packages-v5.nix        | 23750 ++++++++
 .../node-packages/node-packages.json          |    54 +
 pkgs/top-level/all-packages.nix               |    16 +-
 pkgs/top-level/node-packages-generated.nix    | 45520 ----------------
 pkgs/top-level/node-packages.json             |   192 -
 pkgs/top-level/node-packages.nix              |    96 -
 17 files changed, 89723 insertions(+), 45815 deletions(-)
 create mode 100644 pkgs/development/node-packages/README
 create mode 100644 pkgs/development/node-packages/composition-v0_10.nix
 create mode 100644 pkgs/development/node-packages/composition-v4.nix
 create mode 100644 pkgs/development/node-packages/composition-v5.nix
 create mode 100644 pkgs/development/node-packages/default-v0_10.nix
 create mode 100644 pkgs/development/node-packages/default-v4.nix
 create mode 100644 pkgs/development/node-packages/default-v5.nix
 create mode 100755 pkgs/development/node-packages/generate.sh
 create mode 100644 pkgs/development/node-packages/node-env.nix
 create mode 100644 pkgs/development/node-packages/node-packages-v0_10.nix
 create mode 100644 pkgs/development/node-packages/node-packages-v4.nix
 create mode 100644 pkgs/development/node-packages/node-packages-v5.nix
 create mode 100644 pkgs/development/node-packages/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages-generated.nix
 delete mode 100644 pkgs/top-level/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages.nix

[nixlore: this patch is 4538849 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/README b/pkgs/development/node-packages/README
diff --git a/pkgs/development/node-packages/composition-v0_10.nix b/pkgs/development/node-packages/composition-v0_10.nix
diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/composition-v5.nix b/pkgs/development/node-packages/composition-v5.nix
diff --git a/pkgs/development/node-packages/default-v0_10.nix b/pkgs/development/node-packages/default-v0_10.nix
diff --git a/pkgs/development/node-packages/default-v4.nix b/pkgs/development/node-packages/default-v4.nix
diff --git a/pkgs/development/node-packages/default-v5.nix b/pkgs/development/node-packages/default-v5.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v0_10.nix b/pkgs/development/node-packages/node-packages-v0_10.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c8ccebe8881f5ebb7a697abfa6d38179f0d6a0bf.patch
