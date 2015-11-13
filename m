From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/64] ceph: Remove old and git versions
Date: Fri, 13 Nov 2015 03:12:06 +0000
Message-ID: <11001.patch.adde71ea6eae@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001/commits/adde71ea6eae60cee2f9c7768b5ecaf75a1642df
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/0.80.nix | 17 -----------------
 pkgs/tools/filesystems/ceph/0.94.nix | 13 -------------
 pkgs/tools/filesystems/ceph/git.nix  | 13 -------------
 pkgs/top-level/all-packages.nix      |  3 ---
 4 files changed, 46 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/ceph/0.80.nix
 delete mode 100644 pkgs/tools/filesystems/ceph/0.94.nix
 delete mode 100644 pkgs/tools/filesystems/ceph/git.nix

diff --git a/pkgs/tools/filesystems/ceph/0.80.nix b/pkgs/tools/filesystems/ceph/0.80.nix
deleted file mode 100644
index ffb52f3fa5b1..000000000000
--- a/pkgs/tools/filesystems/ceph/0.80.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ callPackage, fetchgit, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "0.80.10";
-
-  src = fetchgit {
-    url = "git://github.com/ceph/ceph.git";
-    rev = "refs/tags/v${version}";
-    sha256 = "1arajccczjdqp7igs17569xlq5cj4azcm5wwixg6ryypjr2grcbl";
-  };
-
-  patches = [
-    ./0001-Cleanup-boost-optionals.patch
-    ./fix-pgrefdebugging.patch
-    ./boost-158.patch
-  ];
-})
diff --git a/pkgs/tools/filesystems/ceph/0.94.nix b/pkgs/tools/filesystems/ceph/0.94.nix
deleted file mode 100644
index abaea41b8c5c..000000000000
--- a/pkgs/tools/filesystems/ceph/0.94.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage, fetchgit, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "0.94.5";
-
-  src = fetchgit {
-    url = "https://github.com/ceph/ceph.git";
-    rev = "refs/tags/v${version}";
-    sha256 = "0xjbs26c06awpsas4ywdqvql7hdx37slk49zmc4k8w87ff4wwxmc";
-  };
-
-  patches = [ ./fix-pgrefdebugging.patch ];
-})
diff --git a/pkgs/tools/filesystems/ceph/git.nix b/pkgs/tools/filesystems/ceph/git.nix
deleted file mode 100644
index 53fe43b93fad..000000000000
--- a/pkgs/tools/filesystems/ceph/git.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage, fetchgit, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "2015-10-16";
-
-  src = fetchgit {
-    url = "git://github.com/ceph/ceph.git";
-    rev = "63d868106efd4d8aef71d498ba84cb2271a95a07";
-    sha256 = "1sx0j50zp0is34x7rpddiizspg2qfscyfwc5yrw3y6hiklpzhz96";
-  };
-
-  patches = [ ./fix-pythonpath.patch ];
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46e103054827..ac6f71b1e23e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1029,12 +1029,9 @@ let
   # The default should always be symlinked to the latest LTS
   # Dev should always point to the latest versioned release
   libceph = ceph.lib;
-  ceph-0_80 = callPackage ../tools/filesystems/ceph/0.80.nix { };
-  ceph-0_94 = callPackage ../tools/filesystems/ceph/0.94.nix { };
   ceph-9 = callPackage ../tools/filesystems/ceph/9.nix { };
   ceph = callPackage ../tools/filesystems/ceph { };
   ceph-dev = lowPrio (callPackage ../tools/filesystems/ceph/dev.nix { });
-  ceph-git = lowPrio (callPackage ../tools/filesystems/ceph/git.nix { });
 
   cfdg = builderDefsPackage (callPackage ../tools/graphics/cfdg) {};
 
