From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: temporarily disable stalled theme genaration
Date: Fri, 18 Oct 2019 10:29:01 +0000
Message-ID: <71325.patch.9889dd287043@nixpkgs.nixlore.dev>
In-Reply-To: <71325@nixpkgs.nixlore.dev>
References: <71325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71325/commits/9889dd287043ca00b3790ed13c600f470e427180
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk ships with themes, but supports regenerating them with sassc, unfortunately
libsass-3.6.2 has bug which makes this stall forever.
---
 pkgs/development/libraries/gtk/3.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 0e4fddaa010f..addf04346de2 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -110,7 +110,8 @@ stdenv.mkDerivation rec {
     ninja
     pkgconfig
     python3
-    sassc
+    # Disable until https://github.com/sass/libsass/issues/3006 is fixed
+    # sassc
     setupHooks
   ];
 
