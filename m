From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] swift: Give slightly friendlier name.
Date: Wed, 25 Jan 2017 16:39:17 +0000
Message-ID: <22138.patch.9507dbae15b8@nixpkgs.nixlore.dev>
In-Reply-To: <22138@nixpkgs.nixlore.dev>
References: <22138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22138/commits/9507dbae15b8f367ad9ceed78f066e58e4696450
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index a9a2ad859977..ae94906b4d90 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -36,7 +36,11 @@
 }:
 
 let
-  version = "3.1-DEVELOPMENT-SNAPSHOT-2017-01-22-a";
+  v_major = "3.1";
+  v_date = "2017-01-22";
+  version = "${v_major}-DEVELOPMENT-SNAPSHOT-${v_date}-a";
+  version_friendly = "${v_major}-${v_date}";
+
   tag = "refs/tags/swift-${version}";
   fetch = repo: sha256:
     fetchgit {
@@ -114,7 +118,7 @@ sources = {
 
 in
 stdenv.mkDerivation rec {
-  name = "swift-${version}";
+  name = "swift-${version_friendly}";
 
   buildInputs = devInputs ++ [
     autoconf
