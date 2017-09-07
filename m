From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] gitlab: 9.4.5 -> 9.5.2
Date: Thu, 07 Sep 2017 10:33:18 +0000
Message-ID: <29074.patch.313ea792442a@nixpkgs.nixlore.dev>
In-Reply-To: <29074@nixpkgs.nixlore.dev>
References: <29074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29074/commits/313ea792442a46e18c16c3952f07c99a67e5f138
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f48144d0e365c83cb527dae0fbf87ebda608dd1)
---
 nixos/modules/services/misc/gitlab.nix        |   46 +-
 .../version-management/gitaly/Gemfile         |    5 +
 .../version-management/gitaly/Gemfile.lock    |   70 +
 .../version-management/gitaly/default.nix     |   32 +-
 .../version-management/gitaly/gemset.nix      |  229 +
 .../gitlab-shell/default.nix                  |    4 +-
 .../gitlab-workhorse/default.nix              |    4 +-
 .../version-management/gitlab/Gemfile         |   55 +-
 .../version-management/gitlab/Gemfile.lock    |  195 +-
 .../version-management/gitlab/default.nix     |  100 +-
 .../version-management/gitlab/fix-36783.patch |   29 +
 .../version-management/gitlab/gemset.nix      |  290 +-
 .../gitlab/nulladapter.patch                  |   18 +-
 .../version-management/gitlab/package.json    |   88 -
 .../version-management/gitlab/yarn.lock       | 5939 ------------
 .../version-management/gitlab/yarn.nix        | 8501 -----------------
 .../ruby-modules/gem-config/default.nix       |    2 +
 17 files changed, 732 insertions(+), 14875 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitaly/Gemfile
 create mode 100644 pkgs/applications/version-management/gitaly/Gemfile.lock
 create mode 100644 pkgs/applications/version-management/gitaly/gemset.nix
 create mode 100644 pkgs/applications/version-management/gitlab/fix-36783.patch
 delete mode 100644 pkgs/applications/version-management/gitlab/package.json
 delete mode 100644 pkgs/applications/version-management/gitlab/yarn.lock
 delete mode 100644 pkgs/applications/version-management/gitlab/yarn.nix

[nixlore: this patch is 553210 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
diff --git a/pkgs/applications/version-management/gitaly/Gemfile b/pkgs/applications/version-management/gitaly/Gemfile
diff --git a/pkgs/applications/version-management/gitaly/Gemfile.lock b/pkgs/applications/version-management/gitaly/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitaly/default.nix b/pkgs/applications/version-management/gitaly/default.nix
diff --git a/pkgs/applications/version-management/gitaly/gemset.nix b/pkgs/applications/version-management/gitaly/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab-shell/default.nix
diff --git a/pkgs/applications/version-management/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/Gemfile b/pkgs/applications/version-management/gitlab/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/Gemfile.lock b/pkgs/applications/version-management/gitlab/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/fix-36783.patch b/pkgs/applications/version-management/gitlab/fix-36783.patch
diff --git a/pkgs/applications/version-management/gitlab/gemset.nix b/pkgs/applications/version-management/gitlab/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/nulladapter.patch b/pkgs/applications/version-management/gitlab/nulladapter.patch
diff --git a/pkgs/applications/version-management/gitlab/package.json b/pkgs/applications/version-management/gitlab/package.json
diff --git a/pkgs/applications/version-management/gitlab/yarn.lock b/pkgs/applications/version-management/gitlab/yarn.lock
diff --git a/pkgs/applications/version-management/gitlab/yarn.nix b/pkgs/applications/version-management/gitlab/yarn.nix
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/313ea792442a46e18c16c3952f07c99a67e5f138.patch
