From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mupdf: fix libclang 22+ compatibility
Date: Sat, 26 Dec 2026 17:07:56 +0000
Message-ID: <607703.patch.045dd602f650@nixpkgs.nixlore.dev>
In-Reply-To: <607703@nixpkgs.nixlore.dev>
References: <607703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607703/commits/045dd602f650ad47043d86b6b0920cc5302c2f22
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index e5888bc8d2b0..f9218e120690 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   fetchFromGitHub,
+  fetchDebianPatch,
   copyDesktopItems,
   makeDesktopItem,
   desktopToDarwinBundle,
@@ -85,6 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-cpp-build.patch
     # 1.28.5 dropped pipcl.py and now tries to install it with pip.
     ./disable-autovenv.patch
+    # Fix libclang 22+ compatibility. See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1154048
+    (fetchDebianPatch {
+      pname = "mupdf";
+      version = "1.28.2+ds1";
+      debianRevision = "4";
+      patch = "0023-fix-ftbfs-with-llvm23.diff";
+      hash = "sha256-sfWf+eBbJgaQBxv8AlulaMR6EOqVO4SNCx+odUTVT84=";
+    })
   ];
 
   postPatch = ''
