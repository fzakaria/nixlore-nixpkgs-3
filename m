From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python: use fixed point
Date: Thu, 07 Jul 2016 19:53:26 +0000
Message-ID: <16784.patch.7112fb8be181@nixpkgs.nixlore.dev>
In-Reply-To: <16784@nixpkgs.nixlore.dev>
References: <16784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16784/commits/7112fb8be181311ea18b6a766cf2708fae5ae65a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/2.6/default.nix            |     2 -
 .../python/cpython/2.7/default.nix            |     2 -
 .../python/cpython/3.3/default.nix            |     3 -
 .../python/cpython/3.4/default.nix            |     3 -
 .../python/cpython/3.5/default.nix            |     3 -
 .../interpreters/python/pypy/2.7/default.nix  |     2 -
 .../python-modules/common-configuration.nix   | 28269 +++++++++++++++
 pkgs/development/python-modules/default.nix   |    41 +
 pkgs/development/python-modules/support.nix   |    78 +
 pkgs/top-level/all-packages.nix               |    54 +-
 pkgs/top-level/python-packages.nix            | 28354 +---------------
 11 files changed, 28431 insertions(+), 28380 deletions(-)
 create mode 100644 pkgs/development/python-modules/common-configuration.nix
 create mode 100644 pkgs/development/python-modules/default.nix
 create mode 100644 pkgs/development/python-modules/support.nix

[nixlore: this patch is 1704249 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/interpreters/python/cpython/2.6/default.nix b/pkgs/development/interpreters/python/cpython/2.6/default.nix
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
diff --git a/pkgs/development/interpreters/python/cpython/3.3/default.nix b/pkgs/development/interpreters/python/cpython/3.3/default.nix
diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
diff --git a/pkgs/development/python-modules/common-configuration.nix b/pkgs/development/python-modules/common-configuration.nix
diff --git a/pkgs/development/python-modules/default.nix b/pkgs/development/python-modules/default.nix
diff --git a/pkgs/development/python-modules/support.nix b/pkgs/development/python-modules/support.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7112fb8be181311ea18b6a766cf2708fae5ae65a.patch
