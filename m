From: "Chris Duncan" <celldee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sway: Add cmake version number flag
Date: Mon, 10 Jul 2017 21:22:23 +0000
Message-ID: <27291.patch.c27ebd41c55f@nixpkgs.nixlore.dev>
In-Reply-To: <27291@nixpkgs.nixlore.dev>
References: <27291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27291/commits/c27ebd41c55f78c1f861959283bd04f6fcb27b4e
X-GitHub-Login: celldee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 7f08ce3686e3..1299540e5ee2 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -26,6 +26,7 @@ in
     '';
 
     makeFlags = "PREFIX=$(out)";
+    cmakeFlags = "-DVERSION=${version}";
     installPhase = "PREFIX=$out make install";
 
     LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ wlc dbus_libs ];
