From: "Nathan Yong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] helix-cli: simplify phases and invoke patchelf correctly
Date: Tue, 09 Oct 2018 03:10:31 +0000
Message-ID: <48091.patch.fad530083b10@nixpkgs.nixlore.dev>
In-Reply-To: <48091@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091/commits/fad530083b10d59bad7f23b97b137341c071cbc9
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @nlewo and @lheckemann
---
 .../version-management/helix-cli/default.nix      | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
index 7a230d66522f..d09c36d406ae 100644
--- a/pkgs/applications/version-management/helix-cli/default.nix
+++ b/pkgs/applications/version-management/helix-cli/default.nix
@@ -9,19 +9,16 @@ stdenv.mkDerivation rec {
     sha256 = "770c38fbd3726bd11abfd450900d492b41b5bd6049703a063fca20d1a70ecdc6";
   };
 
-  buildCommand = ''
-    mkdir -p $out/bin/
-    cp $src $out/bin/p4
-    chmod +x $out/bin/p4
+  dontBuild = true;
+  phases = [ "installPhase" ];
 
-    chmod +w $out/bin/p4
+  installPhase = ''
+    install -D -m755 $src $out/bin/p4
 
-    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath $libPath \
       $out/bin/p4
-
-    chmod -w $out/bin/p4
-  '';
+    '';
 
   libPath = stdenv.lib.makeLibraryPath
     [ stdenv.cc.libc ];
