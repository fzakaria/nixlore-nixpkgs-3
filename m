From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-*-bin: updates
Date: Wed, 07 Jun 2017 22:00:56 +0000
Message-ID: <26462.patch.bcd09188d537@nixpkgs.nixlore.dev>
In-Reply-To: <26462@nixpkgs.nixlore.dev>
References: <26462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26462/commits/bcd09188d5374b031316f0bfbde5b7ed90590eef
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* firefox-beta-bin: 51.0b8 -> 54.0b13

* firefox-devedition-bin: init at 54.0b14

Firefox DevEdition became a new product of Mozilla and is "repackaged"
Firefox Beta with its own release channel and six weeks release cycle as
other channels. It is no longer being built on nightly basis

* updated the update.nix script to facilitata firefox-devedition-bin

* disabling automatic updates by pointing to non existing channel
---
 .../browsers/firefox-bin/beta_sources.nix     | 758 +++++++-------
 .../browsers/firefox-bin/default.nix          |  12 +-
 .../firefox-bin/devedition_sources.nix        | 945 ++++++++++++++++++
 .../browsers/firefox-bin/release_sources.nix  | 935 +++++++++++++++++
 .../browsers/firefox-bin/sources.nix          | 935 -----------------
 .../browsers/firefox-bin/update.nix           |  17 +-
 pkgs/top-level/all-packages.nix               |  19 +
 7 files changed, 2309 insertions(+), 1312 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
 create mode 100644 pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
 delete mode 100644 pkgs/applications/networking/browsers/firefox-bin/sources.nix

[nixlore: this patch is 292924 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/sources.nix b/pkgs/applications/networking/browsers/firefox-bin/sources.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bcd09188d5374b031316f0bfbde5b7ed90590eef.patch
