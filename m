From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kconfig: Patch for CVE-2019-14744
Date: Wed, 02 Oct 2019 18:35:49 +0000
Message-ID: <70263.patch.a7417ebf45a4@nixpkgs.nixlore.dev>
In-Reply-To: <70263@nixpkgs.nixlore.dev>
References: <70263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70263/commits/a7417ebf45a40ab7bce2d48a7fc0b88136a48900
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also: https://phabricator.kde.org/D22979
See also: https://github.com/NixOS/nixpkgs/issues/70102
---
 pkgs/development/libraries/kde-frameworks/kconfig.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kconfig.nix b/pkgs/development/libraries/kde-frameworks/kconfig.nix
index 2650843aa55d..210f4f413293 100644
--- a/pkgs/development/libraries/kde-frameworks/kconfig.nix
+++ b/pkgs/development/libraries/kde-frameworks/kconfig.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, extra-cmake-modules, qtbase, qttools }:
+{ mkDerivation, lib, fetchpatch, extra-cmake-modules, qtbase, qttools }:
 
 mkDerivation {
   name = "kconfig";
@@ -6,6 +6,14 @@ mkDerivation {
     maintainers = [ lib.maintainers.ttuegel ];
     broken = builtins.compareVersions qtbase.version "5.7.0" < 0;
   };
+  patches = [
+    # https://phabricator.kde.org/D22979
+    (fetchpatch {
+      url = "https://cgit.kde.org/kconfig.git/patch/?id=5d3e71b1d2ecd2cb2f910036e614ffdfc895aa22";
+      sha256 = "0vzrwkv3l8dlr786l6h0hqq208i6i1fbnsifi5b36d3732fqbq89";
+      name = "kconfig-D22979.patch";
+    })
+  ];
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [ qttools ];
   propagatedBuildInputs = [ qtbase ];
