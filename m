From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Adding myself as maintainer
Date: Tue, 03 Sep 2013 19:19:44 +0000
Message-ID: <908.patch.761263475da6@nixpkgs.nixlore.dev>
In-Reply-To: <908@nixpkgs.nixlore.dev>
References: <908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/908/commits/761263475da67b90f99c6b01261d81b2f8adfc73
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/mozilla-plugins/fribid/default.nix      | 2 +-
 pkgs/lib/maintainers.nix                                        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
index f3f44b0a6bf1..545666c131e7 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
@@ -4,7 +4,6 @@ stdenv.mkDerivation rec {
   version = "1.0.2";
   name = "fribid-1.0.2";
   builder = ./builder.sh;
-  #name = "fribid-$version";
 
   src = fetchurl {
     url = https://fribid.se/releases/source/fribid-1.0.2.tar.bz2;
@@ -21,6 +20,7 @@ stdenv.mkDerivation rec {
     description = "A browser plugin to manage Swedish BankID:s";
     homepage = http://fribid.se;
     licenses = [ "GPLv2" "MPLv1" ];
+    maintainers = [ lib.maintainers.edwtjo ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
diff --git a/pkgs/lib/maintainers.nix b/pkgs/lib/maintainers.nix
index 78c77f61f4e5..373d2a8da4d3 100644
--- a/pkgs/lib/maintainers.nix
+++ b/pkgs/lib/maintainers.nix
@@ -19,6 +19,7 @@
   bodil = "Bodil Stokke <nix@bodil.org>";
   chaoflow = "Florian Friesdorf <flo@chaoflow.net>";
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
+  edwtjo = "Edward Tjörnhammar <ed@cflags.cc>";
   eelco = "Eelco Dolstra <eelco.dolstra@logicblox.com>";
   ertes = "Ertugrul Söylemez <es@ertes.de>";
   garbas = "Rok Garbas <rok@garbas.si>";
