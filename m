From: "nathyong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] helix-cli: apply suggestions from code review
Date: Tue, 09 Oct 2018 03:10:32 +0000
Message-ID: <48091.patch.d6ba1a90d5f6@nixpkgs.nixlore.dev>
In-Reply-To: <48091@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091/commits/d6ba1a90d5f645375e40b9afc45865b08fdeb89d
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to worldofpeace for the suggestions.

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 .../applications/version-management/helix-cli/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
index d09c36d406ae..60b8f30767c3 100644
--- a/pkgs/applications/version-management/helix-cli/default.nix
+++ b/pkgs/applications/version-management/helix-cli/default.nix
@@ -18,17 +18,17 @@ stdenv.mkDerivation rec {
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath $libPath \
       $out/bin/p4
-    '';
+  '';
 
   libPath = stdenv.lib.makeLibraryPath
     [ stdenv.cc.libc ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Helix Command-Line Client (p4)";
     homepage = https://www.perforce.com;
-    license = stdenv.lib.licenses.unfreeRedistributable;
+    license = licenses.unfreeRedistributable;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ stdenv.lib.maintainers.nathyong ];
+    maintainers = [ maintainers.nathyong ];
   };
 }
 
