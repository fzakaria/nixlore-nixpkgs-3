From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: validate system.stateVersion
Date: Wed, 26 Feb 2020 18:37:34 +0000
Message-ID: <81135.patch.305318d13982@nixpkgs.nixlore.dev>
In-Reply-To: <81135@nixpkgs.nixlore.dev>
References: <81135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81135/commits/305318d13982f009d84be8777da6c482b533c25e
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 9557def622d8..b6653ddd89f6 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -89,6 +89,17 @@ in
   };
 
   config = {
+    assertions = [
+      { assertion = let
+          inherit (lib) versions length stringLength all elem elemAt versionAtLeast;
+          inherit (config.system) stateVersion;
+          parts = versions.splitVersion stateVersion;
+          isVersion = length parts == 2 && all (p: stringLength p == 2) parts;
+          correctMinorVersion = elem (elemAt parts 1) [ "03" "09" ];
+          notNewerThanNixpkgs = versionAtLeast cfg.release stateVersion;
+        in isVersion && correctMinorVersion && notNewerThanNixpkgs;
+        message = "system.stateVersion was not set to a valid NixOS version (e.g. 20.03)."; }
+    ];
 
     system.nixos = {
       # These defaults are set here rather than up there so that
