From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gitlab: Build frontend assets from source
Date: Tue, 01 Oct 2019 22:44:00 +0000
Message-ID: <70216.patch.59324d1fb9d7@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216/commits/59324d1fb9d7deddcec3e7a4db705567880ca59c
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of extracting prebuilt assets from the debian build, build
them from the source. This should give faster package updates and
reduces the amount of data needed to be downloaded by more than 500MB.
---
 .../version-management/gitlab/default.nix     |   102 +-
 .../version-management/gitlab/update.py       |    44 +-
 .../version-management/gitlab/yarnPkgs.nix    | 14221 ++++++++++++++++
 3 files changed, 14313 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitlab/yarnPkgs.nix

[nixlore: this patch is 564810 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
diff --git a/pkgs/applications/version-management/gitlab/yarnPkgs.nix b/pkgs/applications/version-management/gitlab/yarnPkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/59324d1fb9d7deddcec3e7a4db705567880ca59c.patch
