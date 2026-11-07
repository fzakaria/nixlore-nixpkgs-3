From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.ladybird: add WebGL rendering regression test and fix ordering of tests
Date: Sat, 07 Nov 2026 16:30:02 +0000
Message-ID: <584562.patch.47000bea9b2b@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562/commits/47000bea9b2bfe04c6cc25914fe69551ce0ba8bb
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2)
---
 nixos/tests/ladybird.nix | 44 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/ladybird.nix b/nixos/tests/ladybird.nix
index 1f8aa6ed6879..2ae46908da0c 100644
--- a/nixos/tests/ladybird.nix
+++ b/nixos/tests/ladybird.nix
@@ -9,30 +9,58 @@
   };
 
   nodes.machine =
-    { config, pkgs, ... }:
+    { pkgs, ... }:
     {
       imports = [
         ./common/x11.nix
       ];
 
       services.xserver.enable = true;
+      hardware.graphics.enable = true;
       programs.ladybird.enable = true;
       environment.systemPackages = [
         pkgs.groff
         pkgs.groff.perl
       ];
+      environment.etc."ladybird-webgl-test.html".text = ''
+        <!DOCTYPE html>
+        <meta charset="utf-8">
+        <h1 id="status">Waiting for WebGL</h1>
+        <canvas id="canvas" width="8" height="8"></canvas>
+        <script>
+          const status = document.getElementById("status");
+          const gl = document.getElementById("canvas").getContext("webgl");
+          if (gl) {
+            gl.clearColor(1, 0, 0, 1);
+            gl.clear(gl.COLOR_BUFFER_BIT);
+            const pixel = new Uint8Array(4);
+            gl.readPixels(0, 0, 1, 1, gl.RGBA, gl.UNSIGNED_BYTE, pixel);
+            status.textContent = pixel.join(",") === "255,0,0,255"
+              ? "WebGL rendering works" : "Unexpected WebGL pixel: " + pixel.join(",");
+          } else {
+            status.textContent = "WebGL context unavailable";
+          }
+        </script>
+      '';
     };
 
   enableOCR = true;
 
   testScript = ''
+    from datetime import timedelta
+
     machine.wait_for_x()
-    machine.succeed("echo '<!DOCTYPE html><html><body><h1>Hello world</h1></body></html>' > page.html")
-    machine.execute("Ladybird file://$(pwd)/page.html >&2 &")
+    # Ladybird skips the first-run welcome page when given a URL on the command line.
+    # Navigate to the local file only after checking the welcome page.
+    # https://github.com/LadybirdBrowser/ladybird/pull/18067
+    machine.execute("ladybird >&2 &")
     machine.wait_for_window("Ladybird")
-    # On first launch, the welcome tab is selected before the requested page.
     machine.wait_for_text("Welcome to Ladybird")
-    machine.send_key("ctrl-tab")
+    machine.screenshot("welcome")
+
+    machine.succeed("echo '<!DOCTYPE html><html><body><h1>Hello world</h1></body></html>' > /tmp/page.html")
+    machine.send_key("ctrl-l")
+    machine.send_chars("file:///tmp/page.html\n")
     machine.wait_for_text("Hello world")
     machine.screenshot("screen")
 
@@ -42,5 +70,11 @@
     machine.send_chars("file:///tmp/ladybird-test.pdf\n")
     machine.wait_for_text("PDF rendering works")
     machine.screenshot("pdf")
+
+    with subtest("Render and read back a WebGL pixel with the sandbox enabled"):
+        machine.send_key("ctrl-l")
+        machine.send_chars("file:///etc/ladybird-webgl-test.html\n")
+        machine.wait_for_text("WebGL rendering works", timeout=timedelta(seconds=60))
+        machine.screenshot("webgl")
   '';
 }
