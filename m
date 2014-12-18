From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] FIX: Change local state dir, which must be writable, from "/nix/store/...glusterfs..." to "/var"
Date: Thu, 18 Dec 2014 10:26:14 +0000
Message-ID: <5384.patch.d07154b3bc88@nixpkgs.nixlore.dev>
In-Reply-To: <5384@nixpkgs.nixlore.dev>
References: <5384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5384/commits/d07154b3bc8876ef531a2922f7504e96e1510325
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/glusterfs/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
index a101958d8284..47aae427bd11 100644
--- a/pkgs/tools/filesystems/glusterfs/default.nix
+++ b/pkgs/tools/filesystems/glusterfs/default.nix
@@ -19,12 +19,17 @@ stdenv.mkDerivation
 rec {
   inherit (s) name version;
   inherit buildInputs;
+
   preConfigure = ''
     ./autogen.sh
     '';
+
   configureFlags = [
-    ''--with-mountutildir="$out/sbin"''
+    ''--with-mountutildir="$out/sbin" --localstatedir=/var''
     ];
+
+  makeFlags = "DESTDIR=$(out)";
+
   preInstall = ''
     substituteInPlace api/examples/Makefile --replace '$(DESTDIR)' $out
     substituteInPlace geo-replication/syncdaemon/Makefile --replace '$(DESTDIR)' $out
@@ -32,6 +37,12 @@ rec {
     substituteInPlace xlators/features/glupy/examples/Makefile --replace '$(DESTDIR)' $out
     substituteInPlace xlators/features/glupy/src/Makefile --replace '$(DESTDIR)' $out
     '';
+
+  postInstall = ''
+    cp -r $out/$out/* $out
+    rm -r $out/nix
+    '';
+
   src = fetchurl {
     inherit (s) url sha256;
   };
