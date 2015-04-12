From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] boost: Fix path to bzip2 in cross builds.
Date: Sun, 12 Apr 2015 06:45:33 +0000
Message-ID: <7334.patch.32f9dafaa2bc@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/32f9dafaa2bcca30d5dcfdbcab7687a789d767b5
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While cross-building with mingw, the unpackPhase tries to execute the
cross-built bzip2 binary instead of the native binary. To avoid that we
just remove the cross-built bzip2 store path from the $PATH variable in
a custom prePhase.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/boost/generic.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index a4a0f94a596e..e7daa76d4919 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -161,7 +161,15 @@ stdenv.mkDerivation {
   outputs = [ "out" "dev" "lib" ];
 
   crossAttrs = rec {
-    buildInputs = [ expat.crossDrv zlib.crossDrv bzip2.crossDrv ];
+    # Remove foreign binary from path, we only want libbz2!
+    prePhases = [ "fixPath" ];
+    fixPath = ''
+      PATH="$(IFS=:; n=$(for i in $PATH;
+        do [ "''${i##${bzip2.crossDrv}}" != "$i" ] || echo -n "$i:";
+      done); echo "''${n%:}")"
+    '';
+
+    buildInputs = [ expat.crossDrv zlib.crossDrv bzip2 bzip2.crossDrv ];
     # all buildInputs set previously fell into propagatedBuildInputs, as usual, so we have to
     # override them.
     propagatedBuildInputs = buildInputs;
