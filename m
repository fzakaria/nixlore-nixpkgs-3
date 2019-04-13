From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] patchutils: rename 0.3.4 to default
Date: Sat, 13 Apr 2019 21:25:38 +0000
Message-ID: <59422.patch.1d883a0fde15@nixpkgs.nixlore.dev>
In-Reply-To: <59422@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422/commits/1d883a0fde15ee934a10f33364b71d799f42ece9
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/0.3.4.nix   | 6 ------
 pkgs/tools/text/patchutils/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix        | 4 +---
 3 files changed, 7 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/tools/text/patchutils/0.3.4.nix
 create mode 100644 pkgs/tools/text/patchutils/default.nix

diff --git a/pkgs/tools/text/patchutils/0.3.4.nix b/pkgs/tools/text/patchutils/0.3.4.nix
deleted file mode 100644
index eab0e98f95c7..000000000000
--- a/pkgs/tools/text/patchutils/0.3.4.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "0.3.4";
-  sha256 = "0xp8mcfyi5nmb5a2zi5ibmyshxkb1zv1dgmnyn413m7ahgdx8mfg";
-})
diff --git a/pkgs/tools/text/patchutils/default.nix b/pkgs/tools/text/patchutils/default.nix
new file mode 100644
index 000000000000..eab0e98f95c7
--- /dev/null
+++ b/pkgs/tools/text/patchutils/default.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "0.3.4";
+  sha256 = "0xp8mcfyi5nmb5a2zi5ibmyshxkb1zv1dgmnyn413m7ahgdx8mfg";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc3087cc31be..f85d9c3b7428 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4881,9 +4881,7 @@ in
 
   parcellite = callPackage ../tools/misc/parcellite { };
 
-  patchutils = patchutils_0_3_4;
-
-  patchutils_0_3_4 = callPackage ../tools/text/patchutils/0.3.4.nix { };
+  patchutils = callPackage ../tools/text/patchutils { };
 
   patchutils_0_3_3 = callPackage ../tools/text/patchutils/0.3.3.nix { };
 
