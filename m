From: "Joseph Lukasik" <joseph@jgl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add gx-go to nativeBuildInputs for ipfs-cluster
Date: Thu, 30 Aug 2018 21:45:43 +0000
Message-ID: <45818.patch.314d1fcdcb5b@nixpkgs.nixlore.dev>
In-Reply-To: <45818@nixpkgs.nixlore.dev>
References: <45818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45818/commits/314d1fcdcb5b8602d634beaf577757ee5e8b6aee
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ipfs-cluster/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
index d073593d4880..33b9f6151399 100644
--- a/pkgs/applications/networking/ipfs-cluster/default.nix
+++ b/pkgs/applications/networking/ipfs-cluster/default.nix
@@ -21,11 +21,13 @@ buildGoPackage rec {
     sha256 = "132whjyplcifq8747hcdrgbc0amhp618dg049jq5nyslcxfgdypm";
   };
 
+  nativeBuildInputs = [ gx-go ];
+
   preBuild = ''
     # fetchgx stores packages by their ipfs hash
     # this will rewrite github.com/ imports to gx/ipfs/
     cd go/src/${goPackagePath}
-    ${gx-go}/bin/gx-go rewrite
+    gx-go rewrite
   '';
 
   meta = with stdenv.lib; {
