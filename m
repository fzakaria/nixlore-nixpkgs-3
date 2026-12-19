From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/pinchflat: add simple test
Date: Sat, 19 Dec 2026 04:18:16 +0000
Message-ID: <604511.patch.78fdbe9856d6@nixpkgs.nixlore.dev>
In-Reply-To: <604511@nixpkgs.nixlore.dev>
References: <604511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604511/commits/78fdbe9856d6b842dccbbd5a59faca4dbb028ed5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.3 Astra in pi/1.10.0
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/pinchflat.nix                 | 17 +++++++++++++++++
 pkgs/by-name/pi/pinchflat-ngx/package.nix |  6 +++++-
 3 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/pinchflat.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..d6589ac149e9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1511,6 +1511,7 @@ in
   phylactery = runTest ./web-apps/phylactery.nix;
   pict-rs = runTest ./pict-rs.nix;
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
+  pinchflat = runTest ./pinchflat.nix;
   pinnwand = runTest ./pinnwand.nix;
   pixelfed = import ./web-apps/pixelfed { inherit runTestOn; };
   plann = import ./plann.nix { inherit pkgs lib; };
diff --git a/nixos/tests/pinchflat.nix b/nixos/tests/pinchflat.nix
new file mode 100644
index 000000000000..61a0e7e96e6e
--- /dev/null
+++ b/nixos/tests/pinchflat.nix
@@ -0,0 +1,17 @@
+{ ... }:
+{
+  name = "pinchflat";
+
+  nodes.machine.services.pinchflat = {
+    enable = true;
+    selfhosted = true;
+  };
+
+  testScript = { nodes, ... }: ''
+    port = ${toString nodes.machine.services.pinchflat.port}
+    machine.wait_for_unit("pinchflat.service")
+    machine.wait_for_open_port(port)
+    html = machine.succeed(f"curl --fail --location http://localhost:{port}/")
+    assert "Pinchflat-ngx" in html
+  '';
+}
diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index 7cd140671fba..fb76b2626698 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -7,6 +7,7 @@
   fixup-yarn-lock,
   lib,
   nix-update-script,
+  nixosTests,
   nodejs,
   sqlite,
   tailwindcss_4,
@@ -72,7 +73,10 @@ beamPackages.mixRelease rec {
     }
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.nixos = nixosTests.pinchflat;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Enhanced, self-hosted YouTube media manager built on Pinchflat with Material 3 AMOLED UI, PostgreSQL support, OIDC SSO, and disk staging";
