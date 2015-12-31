From: "Anders Papitto" <anderspapitto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatoolkit: 7.0 -> 7.5
Date: Thu, 31 Dec 2015 02:16:19 +0000
Message-ID: <12045.patch.f168ed657bdc@nixpkgs.nixlore.dev>
In-Reply-To: <12045@nixpkgs.nixlore.dev>
References: <12045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12045/commits/f168ed657bdc5929ea6efa2c83174ab87b042951
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/7.5.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                | 4 +++-
 2 files changed, 10 insertions(+), 1 deletion(-)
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
index 6ec1aff8776c..3c3c6860584e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1187,7 +1187,9 @@ let
 
   cudatoolkit7 = callPackage ../development/compilers/cudatoolkit/7.0.nix { };
 
-  cudatoolkit = cudatoolkit7;
+  cudatoolkit75 = callPackage ../development/compilers/cudatoolkit/7.5.nix { };
+
+  cudatoolkit = cudatoolkit75;
 
   curlFull = curl.override {
     idnSupport = true;
