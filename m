From: "sxv" <sujay.vennam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] minor cleanup
Date: Fri, 27 Feb 2015 11:09:47 +0000
Message-ID: <6585.patch.64a40d28d694@nixpkgs.nixlore.dev>
In-Reply-To: <6585@nixpkgs.nixlore.dev>
References: <6585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6585/commits/64a40d28d694633745833535527059acc1eb9388
X-GitHub-Login: sxv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/wmutils-core/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/X11/wmutils-core/default.nix b/pkgs/tools/X11/wmutils-core/default.nix
index 5cf724f41807..c585c8a69d67 100644
--- a/pkgs/tools/X11/wmutils-core/default.nix
+++ b/pkgs/tools/X11/wmutils-core/default.nix
@@ -5,19 +5,15 @@ stdenv.mkDerivation rec {
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/wmutils/core/archive/v1.0.tar.gz";
+    url = "https://github.com/wmutils/core/archive/v${version}.tar.gz";
     sha256 = "10vn56rbrjykcrjr06ki4qc12sri1ywrcvm89nmxlqhkxx4i239p";
   };
 
   buildInputs = [ libxcb ];
 
-  buildPhase = ''
-    make PREFIX=$out
-  '';
-
-  installPhase = ''
-    make PREFIX=$out install
-  '';
+  makeFlags = [ "PREFIX=$out" ];
+  
+  installFlags = [ "PREFIX=$out" ];
 
   meta = with lib; {
     description = "Set of window manipulation tools";
