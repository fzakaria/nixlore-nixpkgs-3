From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swh-lv2: fix name (use date)
Date: Fri, 20 Feb 2015 19:20:34 +0000
Message-ID: <6480.patch.bbbb9c0f93c3@nixpkgs.nixlore.dev>
In-Reply-To: <6480@nixpkgs.nixlore.dev>
References: <6480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6480/commits/bbbb9c0f93c3cde0b1297f35e0a0c817ea66b613
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/swh-lv2/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/swh-lv2/default.nix b/pkgs/applications/audio/swh-lv2/default.nix
index 9b18ab31abf4..2955a9371ff6 100644
--- a/pkgs/applications/audio/swh-lv2/default.nix
+++ b/pkgs/applications/audio/swh-lv2/default.nix
@@ -1,15 +1,12 @@
 { stdenv, fetchgit, fftwSinglePrec, libxslt, lv2, pkgconfig }:
 
-let
-  rev = "ec6b85e19e24ed";
-in
 stdenv.mkDerivation rec {
-  name = "swh-lv2-${rev}";
+  name = "swh-lv2-git-2013-05-17";
 
   src = fetchgit {
-    url = "git://github.com/swh/lv2.git";
-    inherit rev;
-    sha256 = "d0d918ee642cd9649215737fcc008ce2bf55f4ea893a1897138b33775ea60d17";
+    url = "https://github.com/swh/lv2.git";
+    rev = "978d5d8f549fd22048157a6d044af0faeaacbd7f";
+    sha256 = "3a9c042785b856623339aedafa5bc019b41beb8034d8594c7bbd6c9c26368065";
   };
 
   patchPhase = ''
