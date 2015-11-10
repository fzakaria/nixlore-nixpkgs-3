From: "Spencer Whitt" <me@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatoolkit: 7 -> 7.5
Date: Tue, 10 Nov 2015 04:11:25 +0000
Message-ID: <10932.patch.b23aeb21f3a9@nixpkgs.nixlore.dev>
In-Reply-To: <10932@nixpkgs.nixlore.dev>
References: <10932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10932/commits/b23aeb21f3a9936034b06faa0e6319d2a8564ffd
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/7.5.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                | 3 ++-
 2 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/cudatoolkit/7.5.nix

diff --git a/pkgs/development/compilers/cudatoolkit/7.5.nix b/pkgs/development/compilers/cudatoolkit/7.5.nix
new file mode 100644
index 000000000000..9a9f512df4a0
--- /dev/null
+++ b/pkgs/development/compilers/cudatoolkit/7.5.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "7.5.18";
+  sha256 = "1v2ylzp34ijyhcxyh5p6i0cwawwbbdhni2l5l4qm21s1cx9ish88";
+  url = "http://developer.download.nvidia.com/compute/cuda/7.5/Prod/local_installers/cuda_7.5.18_linux.run";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 683fcab8adbf..4758a787d83b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1166,8 +1166,9 @@ let
   cudatoolkit65 = callPackage ../development/compilers/cudatoolkit/6.5.nix { };
 
   cudatoolkit7 = callPackage ../development/compilers/cudatoolkit/7.0.nix { };
+  cudatoolkit75 = callPackage ../development/compilers/cudatoolkit/7.5.nix { };
 
-  cudatoolkit = cudatoolkit7;
+  cudatoolkit = cudatoolkit75;
 
   curlFull = curl.override {
     idnSupport = true;
