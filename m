From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.hid-fanatecff: 0.2.3 -> 0.3.2
Date: Fri, 04 Dec 2026 23:23:59 +0000
Message-ID: <597714.patch.44e18aca4ca0@nixpkgs.nixlore.dev>
In-Reply-To: <597714@nixpkgs.nixlore.dev>
References: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714/commits/44e18aca4ca0d0d5c3f3017a70a853d2f121add4
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index 46a8b3a1621e..a569d867607f 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -14,24 +14,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
-  version = "0.2.3";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "gotzl";
     repo = "hid-fanatecff";
     tag = finalAttrs.version;
-    hash = "sha256-lJ+Pn1OLgZK+T1dsV1mwzAwJJgsouFFwDH7bFUD1SGI=";
+    hash = "sha256-J8stgAocOHRR+CvQWZsycFBBGPcCaSFxGJjvpRXstJk=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   postInstall = ''
     install -Dm644 fanatec.rules \
-      "$out/lib/udev/rules.d/99-fanatec.rules"
+      "$out/lib/udev/rules.d/71-fanatec.rules"
   '';
 
   postPatch = ''
-    substituteInPlace fanatec.rules \
+    substituteInPlace 71-fanatec.rules \
       --replace-fail '/usr/bin/evdev-joystick' '${lib.getExe' linuxconsoletools "evdev-joystick"}' \
       --replace-fail '/bin/sh' '${lib.getExe bashNonInteractive}'
   '';
