From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mautrix-gmessages: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:48 +0000
Message-ID: <600133.patch.3365231a27c1@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/3365231a27c1667b986b3be268ed2699234a2524
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is now checked with versionCheckHook instead of passthru.tests.version.
---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 43 ++++---------------
 1 file changed, 9 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 3ba6f8296b5c..9be5670fa58d 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -1,52 +1,27 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  testers,
-  mautrix-gmessages,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-gmessages";
   version = "26.12";
   tag = "v0.2612.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "gmessages";
-    inherit (finalAttrs) tag;
-    hash = "sha256-MZkPllaHRn/mg7jhYAYAOs450SyzVA8ZtGGTAZCZhm8=";
-  };
-
+  hash = "sha256-MZkPllaHRn/mg7jhYAYAOs450SyzVA8ZtGGTAZCZhm8=";
   vendorHash = "sha256-AhaFI0sYuShUsZx+PhDiemUiAo1ZCexZMABUiA9Kuk0=";
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-gmessages;
-      version = "v${finalAttrs.version}";
-    };
-  };
+  inherit withGoolm;
 
   meta = {
     description = "Matrix-Google Messages puppeting bridge";
-    homepage = "https://github.com/mautrix/gmessages";
-    changelog = "https://github.com/mautrix/gmessages/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       sumnerevans
       logn
     ];
-    mainProgram = "mautrix-gmessages";
   };
-})
+}
