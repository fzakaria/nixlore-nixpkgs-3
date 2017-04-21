From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] econnman: set HOME for compilation with efl-1.19.0
Date: Fri, 21 Apr 2017 17:54:11 +0000
Message-ID: <25095.patch.27f915abe786@nixpkgs.nixlore.dev>
In-Reply-To: <25095@nixpkgs.nixlore.dev>
References: <25095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25095/commits/27f915abe786ff1951aa2aa52efc87c186eb6f03
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/econnman.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/econnman.nix b/pkgs/desktops/enlightenment/econnman.nix
index 60e63dc68ed9..1a66843bbf9e 100644
--- a/pkgs/desktops/enlightenment/econnman.nix
+++ b/pkgs/desktops/enlightenment/econnman.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
 
   pythonPath = [ python2Packages.pythonefl python2Packages.dbus-python ];
 
+  preConfigure = ''
+    export HOME="$TEMPDIR"
+  '';
+
   postInstall = ''
     wrapPythonPrograms
   '';
@@ -22,8 +26,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A user interface for the connman network connection manager";
     homepage = http://enlightenment.org/;
-    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx ];
     platforms = stdenv.lib.platforms.linux;
     license = stdenv.lib.licenses.lgpl3;
+    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx ];
   };
 }
