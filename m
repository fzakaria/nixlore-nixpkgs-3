From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoserver: use systemd instead of qemu for tests
Date: Tue, 29 Dec 2026 21:38:03 +0000
Message-ID: <609137.patch.2e9d2c855b5d@nixpkgs.nixlore.dev>
In-Reply-To: <609137@nixpkgs.nixlore.dev>
References: <609137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609137/commits/2e9d2c855b5d69650e5e4e4d3853a07989cd05df
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/geoserver.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/geoserver.nix b/nixos/tests/geoserver.nix
index 06bc8ec5a54c..0b7c7d27b153 100644
--- a/nixos/tests/geoserver.nix
+++ b/nixos/tests/geoserver.nix
@@ -22,14 +22,12 @@ in
     maintainers = lib.teams.geospatial.members;
   };
 
-  nodes = {
+  containers = {
     machine =
       { pkgs, ... }:
       {
-        virtualisation.diskSize = 2 * 1024;
-
-        # The VM has several Geoserver package installations. They can't be run
-        # in parallel but are launched sequentially during the test run.
+        # The machine has several Geoserver package installations. They can't
+        # be run in parallel but are launched sequentially during the test run.
         # Context managers (see below) are used to start/stop them selectively.
         environment.systemPackages = [
           geoserver
@@ -107,7 +105,5 @@ in
         # Only the importer extension is available.
         machine.succeed(f"{CURL_CMD_REST} {BASE_URL_SERVICE}/rest/imports")
         machine.fail(f"{CURL_CMD_REST} {BASE_URL_SERVICE}/rest/monitor/requests.csv")
-
-
   '';
 }
