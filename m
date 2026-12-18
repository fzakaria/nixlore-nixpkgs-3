From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pumpkin: revert doCheck to true and skip incompatible tests
Date: Fri, 18 Dec 2026 16:34:48 +0000
Message-ID: <604293.patch.a974a33e5061@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293/commits/a974a33e5061baf2976ea32a9d13a2752aead4b6
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pumpkin/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index 8b5dea34bebd..d8a78dee23af 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -53,6 +53,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "pumpkin"
   ];
 
+  cargoTestFlags = [
+    "--"
+    "--skip=telemetry::tests::telemetry_client_send_heartbeat_and_shutdown"
+    "--skip=update_checker::tests::check_for_updates_http"
+  ];
+
   # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
   __darwinAllowLocalNetworking = true;
 
@@ -62,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PUMPKIN_MINECRAFT_SERVER_JAR = minecraft-server-jar;
   };
 
-  doCheck = false;
+  doCheck = true;
 
   passthru = {
     updateScript = nix-update-script { };
