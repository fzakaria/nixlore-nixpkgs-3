From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/50] gnuradio.plugins.ais: fix callPackage gr-osmosdr argument
Date: Sun, 05 Apr 2020 21:49:16 +0000
Message-ID: <84401.patch.423ed5af9afa@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/423ed5af9afad27bbbd874352f98c98b0318a708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index f2aae127c789..11049d17419d 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -34,8 +34,8 @@ rec {
     # TODO: test
     # extraPackages = plugins3_7
   };
-  plugins3_7 = {
-    ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; };
+  plugins3_7 = rec {
+    ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; gr-osmosdr = osmosdr;};
     gsm = callPackage ./plugins/gsm.nix { gnuradio = unwrapped3_7; };
     rds = callPackage ./plugins/rds.nix { gnuradio = unwrapped3_7; };
     nacl = callPackage ./plugins/nacl.nix { gnuradio = unwrapped3_7; };
