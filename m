From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hasklig: 0.4 -> 0.9
Date: Mon, 25 Jul 2016 19:15:51 +0000
Message-ID: <17257.patch.f66f5421dda1@nixpkgs.nixlore.dev>
In-Reply-To: <17257@nixpkgs.nixlore.dev>
References: <17257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17257/commits/f66f5421dda189528c27c12ee42a4cd0a895750f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hasklig/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/hasklig/default.nix b/pkgs/data/fonts/hasklig/default.nix
index d2de6f63be3a..3b5aff984e42 100644
--- a/pkgs/data/fonts/hasklig/default.nix
+++ b/pkgs/data/fonts/hasklig/default.nix
@@ -1,11 +1,12 @@
 {stdenv, fetchurl, unzip}:
 
-stdenv.mkDerivation {
-  name = "hasklig-0.4";
+stdenv.mkDerivation rec {
+  name = "hasklig-${version}";
+  version = "0.9";
 
   src = fetchurl {
-    url = "https://github.com/i-tu/Hasklig/releases/download/0.4/Hasklig-0.4.zip";
-    sha256 = "14j0zfapw6s6x5psp1rvx2i59rxdwb1jgwfgfhzhypr22qy40xi8";
+    url = "https://github.com/i-tu/Hasklig/releases/download/${version}/Hasklig-${version}.zip";
+    sha256 = "0rav55f6j1b8pqjgwvw52b92j2m630ampamlsiiym2xf684wnw2d";
   };
 
   buildInputs = [ unzip ];
@@ -24,6 +25,6 @@ stdenv.mkDerivation {
     description = "A font with ligatures for Haskell code based off Source Code Pro";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ davidrusu ];
+    maintainers = with maintainers; [ davidrusu profpatsch ];
   };
 }
