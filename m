From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] {shout, quassel-webserver}: move to nodePackages
Date: Tue, 14 Nov 2017 11:12:44 +0000
Message-ID: <31655.patch.5ae373b3ebe8@nixpkgs.nixlore.dev>
In-Reply-To: <31655@nixpkgs.nixlore.dev>
References: <31655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31655/commits/5ae373b3ebe83144f0339b0d9d8f5a5c48286885
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both packages are available at the default NPM registry.

related to #31032
---
 .../irc/quassel-webserver/default.nix         |   43 -
 .../quassel-webserver/quassel-webserver.nix   | 2436 --------
 .../networking/irc/shout/default.nix          |   49 -
 .../networking/irc/shout/package.nix          | 5049 -----------------
 .../node-packages/node-packages-v6.json       |    2 +
 .../node-packages/node-packages-v6.nix        | 1290 ++++-
 pkgs/top-level/all-packages.nix               |    4 +-
 7 files changed, 1220 insertions(+), 7653 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/quassel-webserver/default.nix
 delete mode 100644 pkgs/applications/networking/irc/quassel-webserver/quassel-webserver.nix
 delete mode 100644 pkgs/applications/networking/irc/shout/default.nix
 delete mode 100644 pkgs/applications/networking/irc/shout/package.nix

[nixlore: this patch is 284247 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/irc/quassel-webserver/default.nix b/pkgs/applications/networking/irc/quassel-webserver/default.nix
diff --git a/pkgs/applications/networking/irc/quassel-webserver/quassel-webserver.nix b/pkgs/applications/networking/irc/quassel-webserver/quassel-webserver.nix
diff --git a/pkgs/applications/networking/irc/shout/default.nix b/pkgs/applications/networking/irc/shout/default.nix
diff --git a/pkgs/applications/networking/irc/shout/package.nix b/pkgs/applications/networking/irc/shout/package.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5ae373b3ebe83144f0339b0d9d8f5a5c48286885.patch
