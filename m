From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/50] gnuradio3_7-with-packages: add all available plugins linked paths
Date: Sun, 05 Apr 2020 21:49:29 +0000
Message-ID: <84401.patch.7ccd95c2a417@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/7ccd95c2a41781056a78d8e3f1c8dc9f488afd27
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 6631dba1e8ee..a5209bdcc614 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -31,8 +31,7 @@ rec {
     plugins = plugins3_7;
     unwrapped = unwrapped3_7;
     python = python2;
-    # TODO: test
-    # extraPackages = plugins3_7
+    extraPackages = plugins3_7;
   };
   plugins3_7 = rec {
     ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; gr-osmosdr = osmosdr;};
