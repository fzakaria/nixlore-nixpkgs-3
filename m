From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/50] kde4: Remove unused pinned dependencies
Date: Sun, 19 Feb 2017 00:47:16 +0000
Message-ID: <22977.patch.682ae7e893dd@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/682ae7e893ddad1ec7cad3cd1ff8077244380007
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0248cfe9f9c..ff7d7995bb18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16671,17 +16671,9 @@ with pkgs;
   kde4 =
     let
       deps = lib.makeScope newScope (self: {
-        libusb = libusb1;
-        python2Packages = python2Packages;
         inherit (python2Packages) python;
         kdelibs = kdelibs4;
         boost = boost155;
-        subversionClient = subversion18.override {
-          bdbSupport = false;
-          perlBindings = true;
-          pythonBindings = true;
-        };
-        ruby = ruby_2_2; # see https://github.com/NixOS/nixpkgs/pull/12610#issuecomment-188666473
         ffmpeg = ffmpeg_2; # ffmpegthumb doesn't build otherwise
       });
 
