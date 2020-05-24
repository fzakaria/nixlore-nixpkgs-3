From: "Gregor Pogacnik" <1640719+fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SleepyHead: use qt5.makeDerivation and fix for Darwin
Date: Sun, 24 May 2020 19:08:59 +0000
Message-ID: <88806.patch.5e6c3a596489@nixpkgs.nixlore.dev>
In-Reply-To: <88806@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806/commits/5e6c3a596489d34ff4262e7bb2d8fa8b7e8743eb
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sleepyhead/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
index 0753045cc4be..0dae5e38b2f2 100644
--- a/pkgs/applications/misc/sleepyhead/default.nix
+++ b/pkgs/applications/misc/sleepyhead/default.nix
@@ -3,7 +3,7 @@
 let
   name = "sleepyhead-${version}";
   version = "1.0.0-beta-git";
-in stdenv.mkDerivation {
+in qt5.mkDerivation {
   inherit name;
 
   src = fetchgit {
@@ -22,12 +22,19 @@ in stdenv.mkDerivation {
   patchPhase = ''
     patchShebangs configure
   '';
-
-  installPhase = ''
+  
+  installPhase = if stdenv.isDarwin then ''
+    mkdir -p $out/Applications
+    cp -r sleepyhead/SleepyHead.app $out/Applications
+  '' else ''
     mkdir -p $out/bin
     cp sleepyhead/SleepyHead $out/bin
   '';
 
+  postFixup = stdenv.lib.optionalString stdenv.isDarwin ''
+    wrapQtApp "$out/Applications/SleepyHead.app/Contents/MacOS/SleepyHead"
+  '';
+
   meta = with stdenv.lib; {
     homepage = "https://sleepyhead.jedimark.net/";
     description = "Review and explore data produced by CPAP and related machines";
@@ -37,7 +44,6 @@ in stdenv.mkDerivation {
     license = licenses.gpl3;
     platforms = platforms.all;
     maintainers = [ maintainers.krav ];
-    broken = true;
   };
 
 }
