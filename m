From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: split into v4/v6 package set
Date: Fri, 05 May 2017 08:00:34 +0000
Message-ID: <25528.patch.6f7670e8315c@nixpkgs.nixlore.dev>
In-Reply-To: <25528@nixpkgs.nixlore.dev>
References: <25528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25528/commits/6f7670e8315c483b331dd7be572ff2e7835f8b73
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A full package set is not needed for both node versions. The goal is to
remove the large amount of generated files. Instead only packages which
might be needed in v4 development environments are added to a dedicated
node-packages-v4.json file.
---
 pkgs/development/node-packages/generate.sh    |     7 +-
 .../node-packages/node-packages-v4.json       |    10 +
 .../node-packages/node-packages-v4.nix        | 43975 ++--------------
 .../node-packages/node-packages-v6.json       |    70 +
 .../node-packages/node-packages-v6.nix        |  2866 +-
 .../node-packages/node-packages.json          |    71 -
 6 files changed, 6324 insertions(+), 40675 deletions(-)
 create mode 100644 pkgs/development/node-packages/node-packages-v4.json
 create mode 100644 pkgs/development/node-packages/node-packages-v6.json
 delete mode 100644 pkgs/development/node-packages/node-packages.json

[nixlore: this patch is 1816086 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages-v4.json b/pkgs/development/node-packages/node-packages-v4.json
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/6f7670e8315c483b331dd7be572ff2e7835f8b73.patch
