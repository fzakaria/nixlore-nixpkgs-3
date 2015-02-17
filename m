From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Small fixups on window-managers module
Date: Tue, 17 Feb 2015 00:36:34 +0000
Message-ID: <6378.patch.51d9d114d4bd@nixpkgs.nixlore.dev>
In-Reply-To: <6378@nixpkgs.nixlore.dev>
References: <6378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6378/commits/51d9d114d4bd35b7e6261ac251bf872bb4560f44
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds some window managers to NixOS, declaring them
on "nixos/modules/services/x11/window-managers/default.nix".
---
 nixos/modules/services/x11/window-managers/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 628d475c9684..4ed2306331f8 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -8,12 +8,17 @@ in
 
 {
   imports = [
+    ./afterstep.nix
+    ./awesome.nix
     ./bspwm.nix
     ./compiz.nix
+    ./fluxbox.nix
     ./herbstluftwm.nix
     ./i3.nix
+    ./icewm.nix
     ./metacity.nix
     ./openbox.nix
+    ./ratpoison.nix
     ./sawfish.nix
     ./stumpwm.nix
     ./twm.nix
