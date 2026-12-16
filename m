From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopen-wakeword: unbreak on aarch64-linux
Date: Wed, 16 Dec 2026 14:18:36 +0000
Message-ID: <603213.patch.d48b48ace297@nixpkgs.nixlore.dev>
In-Reply-To: <603213@nixpkgs.nixlore.dev>
References: <603213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603213/commits/d48b48ace2977a74bffa26f57dac25c1c767a7fd
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopen-wakeword/default.nix        | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
index 9c005c2640bd..138dddcbecdc 100644
--- a/pkgs/development/python-modules/pyopen-wakeword/default.nix
+++ b/pkgs/development/python-modules/pyopen-wakeword/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage rec {
     numpy
   ];
 
+  # XNNPACK segfaults in the build sandbox on aarch64-linux, because it lacks /sys/devices/system/cpu for cpuinfo.
+  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
@@ -47,12 +50,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    broken =
-      # elftools.common.exceptions.ELFError: Magic number does not match
-      stdenv.hostPlatform.isDarwin
-      ||
-        # segfaults when calling into libtensorflowlite
-        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
+    # elftools.common.exceptions.ELFError: Magic number does not match
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Alternative Python library for openWakeWord";
     homepage = "https://github.com/rhasspy/pyopen-wakeword";
     changelog = "https://github.com/rhasspy/pyopen-wakeword/blob/${src.tag}/CHANGELOG.md";
