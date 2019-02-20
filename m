From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dasht: use pname, quote homepage
Date: Wed, 20 Feb 2019 18:28:22 +0000
Message-ID: <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
In-Reply-To: <56099@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099/commits/6490466c7dcc8be335e52203e28854c33c950e0f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dasht/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
index cfd33edbd053..e12868207970 100644
--- a/pkgs/tools/misc/dasht/default.nix
+++ b/pkgs/tools/misc/dasht/default.nix
@@ -13,12 +13,12 @@
 }:
 
 stdenv.mkDerivation rec {
+  pname   = "dasht";
   version = "2.3.0";
-  name    = "dasht-${version}";
 
   src = fetchFromGitHub {
     owner  = "sunaku";
-    repo   = "dasht";
+    repo   = pname;
     rev    = "v${version}";
     sha256 = "0d0pcjalba58nvxdgn39m4b6n9ifajf3ygyjaqgvzwxzgpzw0a60";
   };
@@ -56,10 +56,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Search API docs offline, in terminal or browser";
-    homepage    = https://sunaku.github.io/dasht/man;
+    homepage    = "https://sunaku.github.io/dasht/man";
     license     = stdenv.lib.licenses.isc;
     platforms   = stdenv.lib.platforms.unix; #cannot test other
     maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
   };
 }
-
