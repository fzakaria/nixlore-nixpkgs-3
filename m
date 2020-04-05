From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/50] gnuradio.plugins.gsm: fix callPackage gr-osmosdr argument
Date: Sun, 05 Apr 2020 21:49:19 +0000
Message-ID: <84401.patch.f623e1aed5e6@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/f623e1aed5e69f3f0b3da6f891a242e0499786f4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 11049d17419d..6631dba1e8ee 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -36,7 +36,7 @@ rec {
   };
   plugins3_7 = rec {
     ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; gr-osmosdr = osmosdr;};
-    gsm = callPackage ./plugins/gsm.nix { gnuradio = unwrapped3_7; };
+    gsm = callPackage ./plugins/gsm.nix { gnuradio = unwrapped3_7; gr-osmosdr = osmosdr;};
     rds = callPackage ./plugins/rds.nix { gnuradio = unwrapped3_7; };
     nacl = callPackage ./plugins/nacl.nix { gnuradio = unwrapped3_7; };
     limesdr = callPackage ./plugins/limesdr.nix { gnuradio = unwrapped3_7; };
