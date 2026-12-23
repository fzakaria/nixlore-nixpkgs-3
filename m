From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nightjar: init module
Date: Wed, 23 Dec 2026 22:25:29 +0000
Message-ID: <606673.patch.8abab2ea97d3@nixpkgs.nixlore.dev>
In-Reply-To: <606673@nixpkgs.nixlore.dev>
References: <606673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606673/commits/8abab2ea97d3267886e71542b4db0e29596a6757
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/nightjar.nix           | 44 ++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nightjar.nix                      | 70 +++++++++++++++++++
 pkgs/by-name/ni/nightjar/package.nix          |  2 +
 6 files changed, 120 insertions(+)
 create mode 100644 nixos/modules/programs/nightjar.nix
 create mode 100644 nixos/tests/nightjar.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 57183797a509..1fe6abb3efb2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
+- [Nightjar](https://rubylight.de/nightjar/), a game streaming client for Moonlight-compatible hosts. Available as [programs.nightjar](#opt-programs.nightjar.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..2bf10ec0105a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -291,6 +291,7 @@
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
   ./programs/nh.nix
+  ./programs/nightjar.nix
   ./programs/nix-index.nix
   ./programs/nix-ld.nix
   ./programs/nix-required-mounts.nix
diff --git a/nixos/modules/programs/nightjar.nix b/nixos/modules/programs/nightjar.nix
new file mode 100644
index 000000000000..4e93e02693f4
--- /dev/null
+++ b/nixos/modules/programs/nightjar.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.nightjar;
+in
+{
+  options.programs.nightjar = {
+    enable = lib.mkEnableOption "Nightjar, a game streaming client for Moonlight-compatible hosts";
+    package = lib.mkPackageOption pkgs "nightjar" { };
+
+    usbip.enable = lib.mkOption {
+      default = false;
+
+      description = ''
+        Whether to install the USB/IP tools of the running kernel and enable
+        polkit, so that Nightjar can forward webcams, audio devices and other
+        USB devices that the user has no permission to open.
+
+        Nightjar asks for an administrator's password before it forwards such a
+        device.
+      '';
+
+      example = true;
+      type = lib.types.bool;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+    ]
+    ++ lib.optional cfg.usbip.enable config.boot.kernelPackages.usbip;
+
+    security.polkit.enable = lib.mkIf cfg.usbip.enable true;
+    services.udev.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ keenanweaver ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..48bbedb2e52d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1280,6 +1280,7 @@ in
   nghttpx = runTest ./nghttpx.nix;
   nginx = import ./nginx { inherit lib runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
+  nightjar = runTest ./nightjar.nix;
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
   nitter = runTest ./nitter.nix;
diff --git a/nixos/tests/nightjar.nix b/nixos/tests/nightjar.nix
new file mode 100644
index 000000000000..615310f8cd36
--- /dev/null
+++ b/nixos/tests/nightjar.nix
@@ -0,0 +1,70 @@
+{ lib, ... }:
+{
+  name = "nightjar";
+
+  nodes = {
+    default = {
+      programs.nightjar.enable = true;
+    };
+
+    usbip =
+      { config, ... }:
+      {
+        environment.etc."nightjar-usb-helper".source =
+          "${config.programs.nightjar.package}/lib/nightjar/nightjar-usb-helper";
+
+        programs.nightjar = {
+          enable = true;
+          usbip.enable = true;
+        };
+
+        virtualisation.qemu.options = [
+          "-device qemu-xhci,id=forward"
+          "-device usb-mouse,bus=forward.0,id=forwarded,serial=nightjar"
+        ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("default"):
+        default.wait_for_unit("multi-user.target")
+        default.succeed("nightjar --version")
+        default.succeed("test -e /etc/udev/rules.d/90-nightjar-usb.rules")
+        default.fail("command -v usbip")
+
+    usbip.wait_for_unit("multi-user.target")
+    helper = usbip.succeed("readlink -f /etc/nightjar-usb-helper").strip()
+
+    with subtest("polkit knows the helper"):
+        action = usbip.succeed("pkaction --verbose --action-id io.github.ramazankara.nightjar.usb")
+        assert helper in action, action
+
+    device = usbip.wait_until_succeeds("grep -lx nightjar /sys/bus/usb/devices/*/serial")
+    busid = device.strip().split("/")[-2]
+    sysfs = f"/sys/bus/usb/devices/{busid}"
+    vendor = usbip.succeed(f"cat {sysfs}/idVendor").strip()
+    product = usbip.succeed(f"cat {sysfs}/idProduct").strip()
+    bind = f"pkexec {helper} bind {busid} {vendor}:{product}:nightjar"
+
+    def bound_driver() -> str:
+        return usbip.succeed(f"basename $(readlink {sysfs}/driver)").strip()
+
+    with subtest("the device goes to usbip-host and back"):
+        assert bound_driver() == "usb"
+        usbip.succeed(bind)
+        assert bound_driver() == "usbip-host"
+        usbip.succeed(f"pkexec {helper} unbind {busid}")
+        assert bound_driver() == "usb"
+
+    with subtest("udev releases an unplugged device"):
+        usbip.succeed(bind)
+        usbip.succeed(f"grep -q {busid} /var/lib/nightjar/usb-bindings")
+        usbip.send_monitor_command("device_del forwarded")
+        usbip.wait_until_fails(f"test -e {sysfs}")
+        usbip.wait_until_fails(f"grep -q {busid} /var/lib/nightjar/usb-bindings", timeout=60)
+  '';
+
+  meta.maintainers = with lib.maintainers; [ keenanweaver ];
+}
diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
index 071caa902996..e4d978a03eab 100644
--- a/pkgs/by-name/ni/nightjar/package.nix
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -29,6 +29,7 @@
   libxtst,
   makeBinaryWrapper,
   nasm,
+  nixosTests,
   pipewire,
   pkg-config,
   pulseaudio,
@@ -204,6 +205,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     pyrowave = callPackage ./pyrowave.nix { nightjar-src = finalAttrs.src; };
+    tests = { inherit (nixosTests) nightjar; };
     updateScript = ./update.sh;
   };
 
