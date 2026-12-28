From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openssh: 10.6p2 -> 10.7p2
Date: Mon, 28 Dec 2026 20:09:14 +0000
Message-ID: <608642.patch.312f3a5cd795@nixpkgs.nixlore.dev>
In-Reply-To: <608642@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642/commits/312f3a5cd795f1e1b39a00ce6e83f5f6b2f10877
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228200914.oWKaFfwFLciakQluefCmQfXspt3qHw6Z69OjAEBv7K0@z>

---
 pkgs/tools/networking/openssh/common.nix  |  3 ++-
 pkgs/tools/networking/openssh/default.nix | 16 +++++++++++++---
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 74a807716d71..6b6ed765f854 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
-
+  ]
+  ++ lib.optionals (lib.versions.majorMinor version == "10.6") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 8c4742c6e764..5299f2971ed6 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -9,16 +9,26 @@ let
   common = opts: callPackage (import ./common.nix opts) { };
 
   # Gets the OpenSSH mirror URL.
-  urlFor = version: "mirror://openbsd/OpenSSH/portable/openssh-${version}.tar.gz";
+  urlFor =
+    version:
+    let
+      urlBase = "mirror://openbsd/OpenSSH/portable";
+    in
+    {
+      # Version line is `OpenSSH_10.7p2, OpenSSL 3.5.10 1 Dec 2026`, seems a release mistake:
+      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
+      "10.7p2" = "${urlBase}/openssh-10.7p1.tar.gz";
+    }
+    .${version} or "${urlBase}/openssh-${version}.tar.gz";
 in
 {
   openssh = common rec {
     pname = "openssh";
-    version = "10.6p2";
+    version = "10.7p2";
 
     src = fetchurl {
       url = urlFor version;
-      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+      hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
     };
 
     extraPatches = [
