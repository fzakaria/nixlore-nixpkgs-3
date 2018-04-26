From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] toplevel: add release-options.nix
Date: Thu, 26 Apr 2018 22:58:25 +0000
Message-ID: <39580.patch.4ff72fd37383@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/4ff72fd3738372ae299bbfda51b1a64607a99dd5
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-options.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/top-level/release-options.nix

diff --git a/pkgs/top-level/release-options.nix b/pkgs/top-level/release-options.nix
new file mode 100644
index 000000000000..2d76b66fbd65
--- /dev/null
+++ b/pkgs/top-level/release-options.nix
@@ -0,0 +1,45 @@
+{ pkgs ? import ../..
+, lib ? import ../../lib }:
+
+lib.mapAttrs (n: v: pkgs v) {
+  headlessLinux = {
+    config = {
+      withGtk = false;
+      withQt = false;
+      withPulseAudio = false;
+      withJack = false;
+      withAlsa = false;
+      withWayland = false;
+      withX11 = false;
+    };
+    localSystem = { system = "x86_64-linux"; };
+  };
+  freeDarwin = {
+    config = {
+      withApple = false;
+      allowUnfree = false;
+    };
+    localSystem = { system = "x86_64-darwin"; };
+  };
+  slnosLinux = {
+    config = {
+      withSystemd = false;
+      withPulseAudio = false;
+    };
+    localSystem = { system = "x86_64-linux"; };
+  };
+  staticLinux = {
+    config = {
+      enableStatic = true;
+      enableDynamic = false;
+    };
+    localSystem = { system = "x86_64-linux"; };
+  };
+  staticDarwin = {
+    config = {
+      enableStatic = true;
+      enableDynamic = false;
+    };
+    localSystem = { system = "x86_64-darwin"; };
+  };
+}
