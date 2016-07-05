From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librsvg_2_40_16: init at 2.40.16
Date: Tue, 05 Jul 2016 20:33:43 +0000
Message-ID: <16735.patch.e06b50f39c05@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735/commits/e06b50f39c05a22102632eea746f6efdae24d8d1
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/2.40.16.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/librsvg/2.40.16.nix

diff --git a/pkgs/development/libraries/librsvg/2.40.16.nix b/pkgs/development/libraries/librsvg/2.40.16.nix
new file mode 100644
index 000000000000..67bdeb58c729
--- /dev/null
+++ b/pkgs/development/libraries/librsvg/2.40.16.nix
@@ -0,0 +1,6 @@
+{ stdenv, callPackage }:
+callPackage ./generic.nix (rec {
+  version = "2.40.16";
+  sha256 = "0bpz6gsq8xi1pb5k9ax6vinph460v14znch3y5yz167s0dmwz2yl";
+})
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4baa8fb10ae..a784f9799104 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8299,6 +8299,8 @@ in
 
   librsvg_2_40_9 = callPackage ../development/libraries/librsvg/2.40.9.nix { };
 
+  librsvg_2_40_16 = callPackage ../development/libraries/librsvg/2.40.16.nix { };
+
   librsvg = librsvg_2_40_9;
 
   librsync = callPackage ../development/libraries/librsync { };
