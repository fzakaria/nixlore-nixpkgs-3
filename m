From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lighttum: remove directly defined phases
Date: Sun, 27 Dec 2026 23:06:57 +0000
Message-ID: <608263.patch.263f4ce8ef9d@nixpkgs.nixlore.dev>
In-Reply-To: <608263@nixpkgs.nixlore.dev>
References: <608263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608263/commits/263f4ce8ef9d817f0e675c58c0d2429adbc735f7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightum/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index 2910f8e188ad..ab743e13f33c 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -36,15 +36,19 @@ stdenv.mkDerivation {
     systemdLibs
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
-      --replace "libsystemd-login" "libsystemd"
+      --replace-fail "libsystemd-login" "libsystemd"
   '';
 
-  installPhase = ''
-    make install prefix=$out bindir=$out/bin docdir=$out/share/doc \
-      mandir=$out/share/man INSTALL="install -c" INSTALLDATA="install -c -m 644"
-  '';
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "bindir=${placeholder "out"}/bin"
+    "docdir=${placeholder "out"}/share/doc"
+    "mandir=${placeholder "out"}/share/man"
+    "INSTALL=install -c"
+    "INSTALLDATA=install -c -m 644"
+  ];
 
   meta = {
     description = "MacBook automatic light sensor daemon";
