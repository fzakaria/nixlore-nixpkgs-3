From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add at_spi2_atk to chrootenv
Date: Sat, 19 Oct 2019 15:49:58 +0000
Message-ID: <71394.patch.977828df1fe2@nixpkgs.nixlore.dev>
In-Reply-To: <71394@nixpkgs.nixlore.dev>
References: <71394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71394/commits/977828df1fe2a96619bdd080a9a12b63826bd24b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for the new Stellaris 2.4 series launcher
---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 5c73e458c1ac..516d4b541f27 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -77,6 +77,7 @@ in buildFHSUserEnv rec {
     libGL
 
     # Not formally in runtime but needed by some games
+    at_spi2_atk
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-ugly
     libdrm
