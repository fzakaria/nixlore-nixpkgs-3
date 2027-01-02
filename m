From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sftpgo-plugin-auth: clean up
Date: Sat, 02 Jan 2027 05:41:32 +0000
Message-ID: <610443.patch.9c08e2718e84@nixpkgs.nixlore.dev>
In-Reply-To: <610443@nixpkgs.nixlore.dev>
References: <610443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610443/commits/9c08e2718e8405638b41cc1b123db66b1b7b9a50
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sf/sftpgo-plugin-auth/package.nix | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
index 18816c1eff3d..d55ca812f147 100644
--- a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
+++ b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
@@ -17,14 +17,24 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-HctQYOgP9h71f9Dcz8nXr+D5Idx9UjeSs3LEBw5zEnA=";
 
-  env.CGO_ENABLED = "0";
+  ldflags = [ "-s" ];
 
-  ldflags = [
-    "-s"
-    "-X github.com/sftpgo/sftpgo-plugin-auth/cmd.commitHash=${finalAttrs.src.rev}"
-  ];
-
-  subPackages = [ "." ];
+  checkFlags =
+    let
+      # Requires a running glauth server
+      skippedTests = [
+        "TestAuthFromCache"
+        "TestConnectFailover"
+        "TestLDAPAuthenticator"
+        "TestLDAPMonitor"
+        "TestLDAPS"
+        "TestMultiAuthenticators"
+        "TestMultiAuthenticatorsCache"
+        "TestPreserveUserChanges"
+        "TestStartTLS"
+      ];
+    in
+    [ "-skip=^${lib.join "$|^" skippedTests}$" ];
 
   passthru.updateScript = nix-update-script { };
 
@@ -35,6 +45,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ connor-grady ];
     mainProgram = "sftpgo-plugin-auth";
-    platforms = lib.platforms.unix;
   };
 })
