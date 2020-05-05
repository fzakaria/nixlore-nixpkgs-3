From: "Thibaut Marty" <github@thibautmarty.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] herbstluftwm: add test
Date: Tue, 05 May 2020 21:21:37 +0000
Message-ID: <87003.patch.0c3ad907a6fc@nixpkgs.nixlore.dev>
In-Reply-To: <87003@nixpkgs.nixlore.dev>
References: <87003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87003/commits/0c3ad907a6fc9ba8b67b8a61334b444489243d70
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/herbstluftwm.nix                  | 29 +++++++++++++++++++
 .../window-managers/herbstluftwm/default.nix  |  7 ++++-
 3 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/herbstluftwm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af619ac99a32..d2ad0e35b23f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -126,6 +126,7 @@ in
   handbrake = handleTestOn ["x86_64-linux"] ./handbrake.nix {};
   haproxy = handleTest ./haproxy.nix {};
   hardened = handleTest ./hardened.nix {};
+  herbstluftwm = handleTest ./herbstluftwm.nix {};
   # 9pnet_virtio used to mount /nix partition doesn't support
   # hibernation. This test happens to work on x86_64-linux but
   # not on other platforms.
diff --git a/nixos/tests/herbstluftwm.nix b/nixos/tests/herbstluftwm.nix
new file mode 100644
index 000000000000..902fc57116ac
--- /dev/null
+++ b/nixos/tests/herbstluftwm.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix ({ lib, ...} : {
+  name = "herbstluftwm";
+
+  meta = {
+    maintainers = with lib.maintainers; [ thibautmarty ];
+    timeout = 30;
+  };
+
+  machine = { lib, ... }: {
+    imports = [ ./common/x11.nix ./common/user-account.nix ];
+    test-support.displayManager.auto.user = "alice";
+    services.xserver.displayManager.defaultSession = lib.mkForce "none+herbstluftwm";
+    services.xserver.windowManager.herbstluftwm.enable = true;
+  };
+
+  testScript = { ... }: ''
+    with subtest("ensure x starts"):
+        machine.wait_for_x()
+        machine.wait_for_file("/home/alice/.Xauthority")
+        machine.succeed("xauth merge ~alice/.Xauthority")
+
+    with subtest("ensure we can open a new terminal"):
+        machine.send_key("alt-ret")
+        machine.sleep(2)
+        machine.wait_for_window(r"alice.*?machine")
+        machine.sleep(2)
+        machine.screenshot("terminal")
+  '';
+})
diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index 7474c18b88be..fbf90f9fe896 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, cmake, pkgconfig, libX11, libXext, libXinerama, libXrandr
-, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
+, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null
+, nixosTests }:
 
 # Doc generation is disabled by default when cross compiling because asciidoc
 # does not cross compile for now
@@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
     libXrandr
   ];
 
+  passthru = {
+    tests.herbstluftwm = nixosTests.herbstluftwm;
+  };
+
   meta = {
     description = "A manual tiling window manager for X";
     homepage = "https://herbstluftwm.org/";
