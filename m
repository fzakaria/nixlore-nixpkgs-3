From: "Unknown" <zraexy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] marble: Fix include install to dev output
Date: Sat, 15 Dec 2018 07:20:45 +0000
Message-ID: <52178.patch.5d4a1a3897e2@nixpkgs.nixlore.dev>
In-Reply-To: <52178@nixpkgs.nixlore.dev>
References: <52178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52178/commits/5d4a1a3897e2d674522bcb3aa0026c9e32d8fd7c
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 956a4b2bb691da64934a73509dc98a6cb9b7e9bc)

Fixes #50938
---
 pkgs/applications/kde/marble.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
index ea140cad5ee5..b02e29e33513 100644
--- a/pkgs/applications/kde/marble.nix
+++ b/pkgs/applications/kde/marble.nix
@@ -14,4 +14,7 @@ mkDerivation {
     qtscript qtsvg qtquickcontrols qtwebkit shared-mime-info krunner kparts
     knewstuff gpsd
   ];
+  preConfigure = ''
+    cmakeFlags+=" -DINCLUDE_INSTALL_DIR=''${!outputDev}/include"
+  '';
 }
