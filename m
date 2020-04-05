From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: 0.2.1 -> 0.5.0
Date: Sun, 05 Apr 2020 22:50:05 +0000
Message-ID: <84408.patch.334a5bc573d1@nixpkgs.nixlore.dev>
In-Reply-To: <84408@nixpkgs.nixlore.dev>
References: <84408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84408/commits/334a5bc573d1bd25139041c80c52ddc9c94247ba
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/ly/default.nix           | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
index f16dd62bb1a4..8f8f6def7032 100644
--- a/pkgs/applications/display-managers/ly/default.nix
+++ b/pkgs/applications/display-managers/ly/default.nix
@@ -1,29 +1,41 @@
-{ stdenv, lib, fetchFromGitHub, linux-pam }:
+{ stdenv, lib, fetchgit, runCommand, path, git, linux-pam, libxcb }:
 
-stdenv.mkDerivation rec { 
+stdenv.mkDerivation rec {
   pname = "ly";
-  version = "0.2.1";
+  version = "0.5.0";
 
-  src = fetchFromGitHub {
-    owner = "cylgom";
-    repo = "ly";
-    rev = version;
-    sha256 = "16gjcrd4a6i4x8q8iwlgdildm7cpdsja8z22pf2izdm6rwfki97d";
-    fetchSubmodules = true;
-  }; 
+  src = let
+    # locally modify `nix-prefetch-git` to recursively use upstream’s .github as .gitmodules…
+    fetchgitMod = args: (fetchgit args).overrideAttrs (oldAttrs: {
+      fetcher = runCommand "nix-prefetch-git-mod" {} ''
+        cp ${path}/pkgs/build-support/fetchgit/nix-prefetch-git $out
+        sed '/^init_submodules\(\)/a [ -e .gitmodules ] || cp .github .gitmodules || true' -i $out
+        chmod 755 $out
+      '';
+    });
+  in
+    fetchgitMod {
+      url = "https://github.com/cylgom/ly.git";
+      rev = "v${version}";
+      sha256 = "05fqpinln1kbxb7cby1ska3nfw9xf60ig2h2nj0xv167fsrqlhly";
+    };
 
-  buildInputs = [ linux-pam ];
-  makeFlags = [ "FLAGS=-Wno-error" ];
+  buildInputs = [ linux-pam libxcb ];
+
+  preConfigure = ''
+    sed '/^FLAGS=/a FLAGS+= -Wno-error=unused-result' -i sub/termbox_next/makefile
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
-    cp bin/ly $out/bin 
+    cp bin/ly $out/bin
   '';
 
   meta = with lib; {
     description = "TUI display manager";
     license = licenses.wtfpl;
     homepage = "https://github.com/cylgom/ly";
+    platforms = platforms.linux;
     maintainers = [ maintainers.spacekookie ];
   };
 }
