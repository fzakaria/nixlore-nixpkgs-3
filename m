From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] quickgui: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:37 +0000
Message-ID: <593662.patch.716ae5669bae@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/716ae5669baea573505230265c9b966d81d199a5
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144137.V-0eVd1ERAamecq4Ht12rgYETwg86-5caIcqPctI6KU@z>

---
 pkgs/by-name/qu/quickgui/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 5f7a5defe457..35239765df93 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -22,11 +22,12 @@ flutter332.buildFlutterApplication rec {
     window_size = "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM=";
   };
 
-  extraWrapProgramArgs = "--prefix PATH : ${
-    lib.makeBinPath [
-      quickemu
-    ]
-  }";
+  extraWrapProgramArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ quickemu ])
+  ];
 
   nativeBuildInputs = [ copyDesktopItems ];
 
