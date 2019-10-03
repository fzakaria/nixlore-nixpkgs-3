From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: 6.5 -> 6.7
Date: Thu, 03 Oct 2019 09:02:56 +0000
Message-ID: <70311.patch.ebb53fc0f1b4@nixpkgs.nixlore.dev>
In-Reply-To: <70311@nixpkgs.nixlore.dev>
References: <70311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70311/commits/ebb53fc0f1b406b4fca39b699950dca9044b23aa
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename 6.5.nix to 6.nix while under active development
---
 pkgs/development/tools/misc/texinfo/6.5.nix | 4 ----
 pkgs/development/tools/misc/texinfo/6.nix   | 4 ++++
 pkgs/top-level/all-packages.nix             | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/texinfo/6.5.nix
 create mode 100644 pkgs/development/tools/misc/texinfo/6.nix

diff --git a/pkgs/development/tools/misc/texinfo/6.5.nix b/pkgs/development/tools/misc/texinfo/6.5.nix
deleted file mode 100644
index 34596f306581..000000000000
--- a/pkgs/development/tools/misc/texinfo/6.5.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "6.5";
-  sha256 = "0qjzvbvnv9003xdrcpi3jp7y68j4hq2ciw9frh2hghh698zlnxvp";
-}
diff --git a/pkgs/development/tools/misc/texinfo/6.nix b/pkgs/development/tools/misc/texinfo/6.nix
new file mode 100644
index 000000000000..7915d6e3c6be
--- /dev/null
+++ b/pkgs/development/tools/misc/texinfo/6.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "6.7";
+  sha256 = "1aicn1v3czqii08wc91jw089n1x3gfchkf808q2as59dak0h714q";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88ce26c91e85..34b6500b2a2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10662,7 +10662,7 @@ in
   texinfo413 = callPackage ../development/tools/misc/texinfo/4.13a.nix { };
   texinfo4 = texinfo413;
   texinfo5 = callPackage ../development/tools/misc/texinfo/5.2.nix { };
-  texinfo6 = callPackage ../development/tools/misc/texinfo/6.5.nix { };
+  texinfo6 = callPackage ../development/tools/misc/texinfo/6.nix { };
   texinfo = texinfo6;
   texinfoInteractive = appendToName "interactive" (
     texinfo.override { interactive = true; }
