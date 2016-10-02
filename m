From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland: revert global version back to 1.9
Date: Sun, 02 Oct 2016 18:20:47 +0000
Message-ID: <19168.patch.b1c4cb3830b4@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168/commits/b1c4cb3830b48e20c1fb36ace9680d08b8398112
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dirty fix for #16779 until we have a better way.
Only using the old wayland for mesa breaks stuff silently (for example
KDE).
---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46fa8a580e15..f88f5382be98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8785,7 +8785,6 @@ in
   mesa_drivers = mesaDarwinOr (
     let mo = mesa_noglu.override {
       grsecEnabled = config.grsecurity or false;
-      wayland = wayland_1_9; # work-around for #16779
     };
     in mo.drivers
   );
@@ -9731,7 +9730,9 @@ in
     inherit (darwin) libiconv;
   };
 
-  wayland = callPackage ../development/libraries/wayland {
+  wayland = wayland_1_9; # work around #16779
+
+  wayland_latest = callPackage ../development/libraries/wayland {
     graphviz = graphviz-nox;
   };
 
