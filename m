From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich-public-proxy: use ephemeral RootDirectory
Date: Tue, 29 Dec 2026 00:34:32 +0000
Message-ID: <608747.patch.7240a176db78@nixpkgs.nixlore.dev>
In-Reply-To: <608747@nixpkgs.nixlore.dev>
References: <608747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608747/commits/7240a176db78f979349e713e4e400298d742caf9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich-public-proxy.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
index 792680e4f254..d86322e5444f 100644
--- a/nixos/modules/services/web-apps/immich-public-proxy.nix
+++ b/nixos/modules/services/web-apps/immich-public-proxy.nix
@@ -104,6 +104,10 @@ in
         RestartSec = 3;
 
         # Hardening
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "/etc"
+        ];
         CapabilityBoundingSet = "";
         NoNewPrivileges = true;
         PrivateUsers = true;
@@ -125,6 +129,8 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
+        RootDirectory = "%t/%N";
+        RuntimeDirectory = "%N";
       };
     };
 
