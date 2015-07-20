From: "Spencer Janssen" <spencerjanssen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weston: 1.7.0 -> 1.8.0
Date: Mon, 20 Jul 2015 08:34:40 +0000
Message-ID: <8899.patch.75093c862528@nixpkgs.nixlore.dev>
In-Reply-To: <8899@nixpkgs.nixlore.dev>
References: <8899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8899/commits/75093c862528b1626b3f7e346a37bcaa691ff4ea
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland was updated from 1.7.0 to 1.8.1, however there is no
corresponding 1.8.1 release for Weston.
---
 pkgs/applications/window-managers/weston/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 9b88400ef535..d270d3a2b1d6 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -6,11 +6,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "weston-${wayland.version}";
+  name = "weston-${version}";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "http://wayland.freedesktop.org/releases/${name}.tar.xz";
-    sha256 = "1kb6a494j56sh7iy43xwkjlr3bh0nnkq4bkimwj6qirzbya12i8w";
+    sha256 = "04nkbbdglh0pqznxkdqvak3pc53jmz24d0658bn5r0cf6agycqw9";
   };
 
   buildInputs = [
