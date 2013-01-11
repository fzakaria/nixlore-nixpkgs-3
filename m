From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] patchelf the libraries: they need rpath set for sound to work
Date: Fri, 11 Jan 2013 17:43:07 +0000
Message-ID: <260.patch.69b752de5739@nixpkgs.nixlore.dev>
In-Reply-To: <260@nixpkgs.nixlore.dev>
References: <260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260/commits/69b752de5739054ef42e416e3743ab1b21c33af3
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vessel/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
index e1779d1a4db4..e6f3523fa246 100644
--- a/pkgs/games/vessel/default.nix
+++ b/pkgs/games/vessel/default.nix
@@ -51,6 +51,13 @@ stdenv.mkDerivation rec {
       --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
       $out/libexec/strangeloop/vessel/x86/vessel.x86
 
+    # we need to libs to find their deps
+    for lib in $out/libexec/strangeloop/vessel/x86/lib* ; do
+    patchelf \
+      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
+      $lib
+    done
+
     cat > $out/bin/Vessel << EOW
     #!/bin/sh
     cd $out/libexec/strangeloop/vessel/
