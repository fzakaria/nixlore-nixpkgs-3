From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gitlab: 8.17.6 -> 9.3.4
Date: Wed, 05 Jul 2017 22:06:09 +0000
Message-ID: <27159.patch.0c7c421baa25@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159/commits/0c7c421baa25782a658581fb609240a91400523d
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix        |   73 +-
 .../version-management/gitaly/default.nix     |   31 +
 .../gitlab-shell/default.nix                  |   11 +-
 .../gitlab-shell/fixes.patch                  |   17 +
 .../remove-hardcoded-locations.patch          |   20 +-
 .../gitlab-workhorse/default.nix              |    4 +-
 .../version-management/gitlab/Gemfile         |  204 +-
 .../version-management/gitlab/Gemfile.lock    |  449 +-
 .../version-management/gitlab/default.nix     |   86 +-
 .../version-management/gitlab/gemset.nix      | 3641 ++++---
 .../gitlab/nulladapter.patch                  |   53 +-
 .../version-management/gitlab/package.json    |   89 +
 .../gitlab/remove-hardcoded-locations.patch   |   99 +-
 .../version-management/gitlab/yarn.lock       | 6026 ++++++++++++
 .../version-management/gitlab/yarn.nix        | 8618 +++++++++++++++++
 .../ruby-modules/gem-config/default.nix       |    4 +
 pkgs/top-level/all-packages.nix               |    2 +
 17 files changed, 17680 insertions(+), 1747 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitaly/default.nix
 create mode 100644 pkgs/applications/version-management/gitlab-shell/fixes.patch
 create mode 100644 pkgs/applications/version-management/gitlab/package.json
 create mode 100644 pkgs/applications/version-management/gitlab/yarn.lock
 create mode 100644 pkgs/applications/version-management/gitlab/yarn.nix

[nixlore: this patch is 694977 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
diff --git a/pkgs/applications/version-management/gitaly/default.nix b/pkgs/applications/version-management/gitaly/default.nix
diff --git a/pkgs/applications/version-management/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab-shell/default.nix
diff --git a/pkgs/applications/version-management/gitlab-shell/fixes.patch b/pkgs/applications/version-management/gitlab-shell/fixes.patch
diff --git a/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch
diff --git a/pkgs/applications/version-management/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/Gemfile b/pkgs/applications/version-management/gitlab/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/Gemfile.lock b/pkgs/applications/version-management/gitlab/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gemset.nix b/pkgs/applications/version-management/gitlab/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/nulladapter.patch b/pkgs/applications/version-management/gitlab/nulladapter.patch
diff --git a/pkgs/applications/version-management/gitlab/package.json b/pkgs/applications/version-management/gitlab/package.json
diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
diff --git a/pkgs/applications/version-management/gitlab/yarn.lock b/pkgs/applications/version-management/gitlab/yarn.lock
diff --git a/pkgs/applications/version-management/gitlab/yarn.nix b/pkgs/applications/version-management/gitlab/yarn.nix
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0c7c421baa25782a658581fb609240a91400523d.patch
