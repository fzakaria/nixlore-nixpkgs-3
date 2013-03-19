From: "modulistic" <modulistic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] i3 window manager: cairo.override with xcbSupport enabled, on par with i3lock
Date: Tue, 19 Mar 2013 23:21:56 +0000
Message-ID: <397.patch.1eb437784021@nixpkgs.nixlore.dev>
In-Reply-To: <397@nixpkgs.nixlore.dev>
References: <397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397/commits/1eb437784021521d57ae96980bf447e9162d4415
X-GitHub-Login: modulistic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d3e4cca9a24..a1c0d4bc72e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7224,7 +7224,9 @@ let
 
   hydrogen = callPackage ../applications/audio/hydrogen { };
 
-  i3 = callPackage ../applications/window-managers/i3 { };
+  i3 = callPackage ../applications/window-managers/i3 {
+    cairo = cairo.override { xcbSupport = true; };
+  };
 
   i3lock = callPackage ../applications/window-managers/i3/lock.nix {
     cairo = cairo.override { xcbSupport = true; };
