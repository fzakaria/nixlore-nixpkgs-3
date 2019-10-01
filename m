From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gitlab: Refactor for new repo structure
Date: Tue, 01 Oct 2019 22:44:01 +0000
Message-ID: <70216.patch.afa3abf632a0@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216/commits/afa3abf632a07a627a651ae7f8fdaad0c6e8919b
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab recently restructured their repos; whereas previously they had
one gitlab-ce and one gitlab-ee repo, they're now one and the
same. All proprietary components are put into the ee subdirectory -
removing it gives us the foss / community version of GitLab. For more
info, see
https://about.gitlab.com/2019/02/21/merging-ce-and-ee-codebases/

This gives us the opportunity to simplify things quite a bit, since we
don't have to keep track of two separate versions of either the base
data or rubyEnv.
---
 .../version-management/gitlab/data.json       |   39 +-
 .../version-management/gitlab/default.nix     |   14 +-
 .../gitlab/rubyEnv-ce/Gemfile                 |  471 --
 .../gitlab/rubyEnv-ce/Gemfile.lock            | 1336 -----
 .../gitlab/rubyEnv-ce/gemset.nix              | 4315 --------------
 .../gitlab/rubyEnv-ee/Gemfile                 |  471 --
 .../gitlab/rubyEnv-ee/Gemfile.lock            | 1336 -----
 .../gitlab/rubyEnv-ee/gemset.nix              | 4285 --------------
 .../version-management/gitlab/rubyEnv/Gemfile |  471 ++
 .../gitlab/rubyEnv/Gemfile.lock               | 1336 +++++
 .../gitlab/rubyEnv/gemset.nix                 | 4943 +++++++++++++++++
 .../version-management/gitlab/update.py       |  101 +-
 12 files changed, 6802 insertions(+), 12316 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
 create mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix

[nixlore: this patch is 533635 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv-ce/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv-ce/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv-ee/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv-ee/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/afa3abf632a07a627a651ae7f8fdaad0c6e8919b.patch
