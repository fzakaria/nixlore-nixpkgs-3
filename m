From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] bctoolbox: fix build with gcc9
Date: Tue, 03 Sep 2019 20:39:39 +0000
Message-ID: <68029.patch.a45f93171b39@nixpkgs.nixlore.dev>
In-Reply-To: <68029@nixpkgs.nixlore.dev>
References: <68029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68029/commits/a45f93171b399e12d6d1a7d0f9ee027372b2878c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bctoolbox/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/bctoolbox/default.nix b/pkgs/development/libraries/bctoolbox/default.nix
index 2730696344e0..3f64ca2addf1 100644
--- a/pkgs/development/libraries/bctoolbox/default.nix
+++ b/pkgs/development/libraries/bctoolbox/default.nix
@@ -1,9 +1,17 @@
-{stdenv, fetchFromGitHub, cmake, mbedtls, bcunit, srtp}:
+{stdenv, fetchpatch, fetchFromGitHub, cmake, mbedtls, bcunit, srtp}:
 stdenv.mkDerivation rec {
   name = "${baseName}-${version}";
   baseName = "bctoolbox";
   version = "0.6.0";
-  buildInputs = [cmake mbedtls bcunit srtp];
+  nativeBuildInputs = [cmake];
+  buildInputs = [mbedtls bcunit srtp];
+  patches = [
+    (fetchpatch {
+      name = "fix-gcc9.patch";
+      url = "https://github.com/BelledonneCommunications/bctoolbox/commit/2425a224634c7a70ae91f809bbab51771f0a30d7.patch";
+      sha256 = "0ib859mwwlr6jk6qbwp6x25pp8wgv21lh0qgdsx5hyzwdzqx1b3h";
+    })
+  ];
   src = fetchFromGitHub {
     owner = "BelledonneCommunications";
     repo = baseName;
