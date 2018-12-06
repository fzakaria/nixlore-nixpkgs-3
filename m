From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: Regenerate and fix azure-cli
Date: Thu, 06 Dec 2018 10:14:10 +0000
Message-ID: <51613.patch.6d21e8d36115@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613/commits/6d21e8d361157697dfe870f90eddceacecc3e576
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regenerates the `nixpkgs` NodeJS set (and updates all dependencies
internally).

Also, the `azure-cli` package doesn't build with NodeJS 10, so now
NodeJS 8 is used for `azure-cli`.

Signed-off-by: Maximilian Bosch <maximilian@mbosch.me>
---
 .../node-packages/node-packages-v10.json      |    1 -
 .../node-packages/node-packages-v10.nix       | 3041 +++--------------
 .../node-packages/node-packages-v6.nix        |   16 +-
 .../node-packages/node-packages-v8.json       |    1 +
 .../node-packages/node-packages-v8.nix        | 1936 ++++++++++-
 pkgs/top-level/all-packages.nix               |    2 +-
 6 files changed, 2499 insertions(+), 2498 deletions(-)

[nixlore: this patch is 266909 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6d21e8d361157697dfe870f90eddceacecc3e576.patch
