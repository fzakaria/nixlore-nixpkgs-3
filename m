From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albert: 0.8.10 -> 0.8.11
Date: Thu, 29 Sep 2016 23:52:50 +0000
Message-ID: <19091.patch.55c3b1e0caf7@nixpkgs.nixlore.dev>
In-Reply-To: <19091@nixpkgs.nixlore.dev>
References: <19091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19091/commits/55c3b1e0caf7844a09592392bb429ce916ee0892
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/albert/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
index 655fa5b9405d..b339d8aeb7b3 100644
--- a/pkgs/applications/misc/albert/default.nix
+++ b/pkgs/applications/misc/albert/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name    = "albert-${version}";
-  version = "0.8.10";
+  version = "0.8.11";
 
   src = fetchFromGitHub {
     owner  = "manuelschneid3r";
     repo   = "albert";
     rev    = "v${version}";
-    sha256 = "1x8fpc6rnjifh405p385avdaww4v8ld6qwczqwmkzgbcn15gman7";
+    sha256 = "12ag30l3dd05hg0d08ax4c8dvp24lgd677szkq445xzvvhggxr37";
   };
 
   nativeBuildInputs = [ cmake makeQtWrapper ];
@@ -21,11 +21,11 @@ stdenv.mkDerivation rec {
     wrapQtProgram $out/bin/albert
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage    = https://github.com/manuelSchneid3r/albert;
     description = "Desktop agnostic launcher";
-    license     = stdenv.lib.licenses.gpl3Plus;
-    maintainers = [ stdenv.lib.maintainers.ericsagnes ];
-    platforms = stdenv.lib.platforms.linux;
+    license     = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ericsagnes ];
+    platforms   = platforms.linux;
   };
 }
