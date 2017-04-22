From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wallabag: 2.2.0 -> 2.2.1, workaround wallabag#2794
Date: Sat, 22 Apr 2017 18:30:53 +0000
Message-ID: <25120.patch.8bee6abbd850@nixpkgs.nixlore.dev>
In-Reply-To: <25120@nixpkgs.nixlore.dev>
References: <25120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25120/commits/8bee6abbd850eff14ff1c9331dccebb734be2695
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wallabag/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index 353419f82f24..fab93e163244 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -2,18 +2,23 @@
 
 stdenv.mkDerivation rec {
   name = "wallabag-${version}";
-  version = "2.2.0";
+  version = "2.2.1";
 
   # remember to rm -r var/cache/* after a rebuild or unexpected errors will occur
 
   src = fetchurl {
     url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
-    sha256 = "0aix2iwwb9imqqhgbxpk8n9pr6875ljkwz7jpjnjdzlk7ndzvl7w";
+    sha256 = "0kp1fkfipsbz14kpp107nwknb3s54jwxprcwmsh19gl97jmwnq0g";
   };
 
   outputs = [ "out" "doc" ];
 
   patchPhase = ''
+    # workaround for https://github.com/wallabag/wallabag/issues/2794
+    ln -sf ../../vendor/friendsofsymfony/jsrouting-bundle/Resources/public ./web/bundles/fosjsrouting
+    ln -sf ../../vendor/nelmio/api-doc-bundle/Nelmio/ApiDocBundle/Resources/public ./web/bundles/nelmioapidoc
+    ln -sf ../../vendor/white-october/pagerfanta-bundle/Resources/public ./web/bundles/whiteoctoberpagerfanta
+
     rm Makefile # use the "shared hosting" package with bundled dependencies
     substituteInPlace app/AppKernel.php \
       --replace "__DIR__" "getenv('WALLABAG_DATA')"
