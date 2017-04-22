From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wallabag: 2.2.1 -> 2.2.2
Date: Sat, 22 Apr 2017 18:30:54 +0000
Message-ID: <25120.patch.c52089192aef@nixpkgs.nixlore.dev>
In-Reply-To: <25120@nixpkgs.nixlore.dev>
References: <25120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25120/commits/c52089192aef3976c661b6dd3cfc3aadfc70f6c9
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wallabag/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index fab93e163244..c7067ffbd535 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -2,23 +2,18 @@
 
 stdenv.mkDerivation rec {
   name = "wallabag-${version}";
-  version = "2.2.1";
+  version = "2.2.2";
 
   # remember to rm -r var/cache/* after a rebuild or unexpected errors will occur
 
   src = fetchurl {
     url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
-    sha256 = "0kp1fkfipsbz14kpp107nwknb3s54jwxprcwmsh19gl97jmwnq0g";
+    sha256 = "0l8zba2risi8lsmff0fbgplfqdiqp7jz0f93z4lbqv8iavaqpna0";
   };
 
   outputs = [ "out" "doc" ];
 
   patchPhase = ''
-    # workaround for https://github.com/wallabag/wallabag/issues/2794
-    ln -sf ../../vendor/friendsofsymfony/jsrouting-bundle/Resources/public ./web/bundles/fosjsrouting
-    ln -sf ../../vendor/nelmio/api-doc-bundle/Nelmio/ApiDocBundle/Resources/public ./web/bundles/nelmioapidoc
-    ln -sf ../../vendor/white-october/pagerfanta-bundle/Resources/public ./web/bundles/whiteoctoberpagerfanta
-
     rm Makefile # use the "shared hosting" package with bundled dependencies
     substituteInPlace app/AppKernel.php \
       --replace "__DIR__" "getenv('WALLABAG_DATA')"
