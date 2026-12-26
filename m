From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.skytemple-files: fix build
Date: Sat, 26 Dec 2026 22:25:13 +0000
Message-ID: <607796.patch.f3cb7fcbe79d@nixpkgs.nixlore.dev>
In-Reply-To: <607796@nixpkgs.nixlore.dev>
References: <607796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607796/commits/f3cb7fcbe79d31b4ac29d719ef7d563598b52f47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226222513.ovOdSY2DxOhmdBCDuP4yE_WcYyktzwUWkoq9ZXW-cT8@z>

---
 .../python-modules/skytemple-files/default.nix     | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index da4073032608..7802f347fe6f 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -46,6 +47,19 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
   };
 
+  patches = [
+    # Fix compatibility with Pillow 13, pending upstream inclusion:
+    # https://github.com/SkyTemple/skytemple-files/pull/593
+    (fetchpatch {
+      url = "https://github.com/SkyTemple/skytemple-files/commit/b9ef40dc9e080b762e7e7332cfd922d893868e31.patch";
+      includes = [
+        "skytemple_files/common/tiled_image.py"
+        "skytemple_files/common/util.py"
+      ];
+      hash = "sha256-7R1C/F5rhFjk8cC4CZ8hohx6Rlh9VqLttyFreIeMd2Y=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace \
       skytemple_files/patch/arm_patcher.py \
