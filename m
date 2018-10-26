From: =?utf-8?q?Kristoffer_Th=C3=B8mt_Ravneberg?= <ktra@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] gitlab-ee: Add ee rubyEnv, fixes regression introduced by 11.3.0 in #45574
Date: Fri, 26 Oct 2018 14:11:39 +0000
Message-ID: <49154.patch.71f195761f72@nixpkgs.nixlore.dev>
In-Reply-To: <49154@nixpkgs.nixlore.dev>
References: <49154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49154/commits/71f195761f72a3a4227c94d3e3ce4f65a37f58f6
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0083ca12664a4fbda9a8716267c5173676a8194a)
---
 .../version-management/gitlab/Gemfile         |  446 --
 .../version-management/gitlab/Gemfile.lock    | 1202 ------
 .../version-management/gitlab/default.nix     |    2 +-
 .../version-management/gitlab/gemset.nix      | 3560 ----------------
 .../gitlab/rubyEnv-ce/Gemfile                 |  446 ++
 .../gitlab/rubyEnv-ce/Gemfile.lock            | 1202 ++++++
 .../gitlab/rubyEnv-ce/gemset.nix              | 3560 ++++++++++++++++
 .../gitlab/rubyEnv-ee/Gemfile                 |  461 +++
 .../gitlab/rubyEnv-ee/Gemfile.lock            | 1239 ++++++
 .../gitlab/rubyEnv-ee/gemset.nix              | 3681 +++++++++++++++++
 10 files changed, 10590 insertions(+), 5209 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitlab/Gemfile
 delete mode 100644 pkgs/applications/version-management/gitlab/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/gitlab/gemset.nix
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix

[nixlore: this patch is 434412 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/Gemfile b/pkgs/applications/version-management/gitlab/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/Gemfile.lock b/pkgs/applications/version-management/gitlab/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gemset.nix b/pkgs/applications/version-management/gitlab/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/71f195761f72a3a4227c94d3e3ce4f65a37f58f6.patch
