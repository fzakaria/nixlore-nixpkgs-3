From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Tue, 12 Aug 2014 02:43:14 +0000
Message-ID: <3548.patch.a8221e5d441a@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548/commits/a8221e5d441a2ea68f205b60c93de4e839873a3a
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/2.19/builder.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.19/builder.sh b/pkgs/development/libraries/glibc/2.19/builder.sh
index 3b077cbb3fd5..4d5ca971cb93 100644
--- a/pkgs/development/libraries/glibc/2.19/builder.sh
+++ b/pkgs/development/libraries/glibc/2.19/builder.sh
@@ -46,9 +46,13 @@ postInstall() {
         ln -s lib $out/lib64
     fi
 
-    # This file, that should not remain in the glibc derivation,
-    # may have not been created during the preInstall
-    rm -f $out/lib/libgcc_s.so.1
+    # Replace the symlink with a copy, so we don't leave a dependency
+    # on bootstrap-tools in the final output.  The libgcc_s library is
+    # used by programs linked against glibc at runtime without
+    # explicitly linking against libgcc_s.
+    cp -aL $out/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.real
+    rm $out/lib/libgcc_s.so.1
+    mv $out/lib/libgcc_s.so.real $out/lib/libgcc_s.so.1
 
     # Get rid of more unnecessary stuff.
     rm -rf $out/var $out/sbin/sln
