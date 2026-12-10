From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] mautrix-linkedin: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:56 +0000
Message-ID: <600133.patch.d421e93a4819@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/d421e93a481940cc3421e955974b87217002649d
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 43 +++++---------------
 1 file changed, 10 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
index 18e27a03c695..281b082e66c6 100644
--- a/pkgs/by-name/ma/mautrix-linkedin/package.nix
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -1,49 +1,26 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-linkedin";
-  tag = "v0.2611.0";
   version = "26.11";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "linkedin";
-    tag = finalAttrs.tag;
-    hash = "sha256-If4IipwjrFEfAy84Ea2QWnynlbAHalX2vf3CszQaPYg=";
-  };
-
+  tag = "v0.2611.0";
+  hash = "sha256-If4IipwjrFEfAy84Ea2QWnynlbAHalX2vf3CszQaPYg=";
   vendorHash = "sha256-mjL+Dyq/f1A1nShVXo0TH5VxuVFNvsG45OnUSfpW6O0=";
 
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  # will become the default at the next release, other bridges already use it
-  tags = [ "goolm" ];
-
-  doCheck = true;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = nix-update-script { };
+  inherit withGoolm;
 
   meta = {
-    homepage = "https://github.com/mautrix/linkedin";
     description = "Matrix-LinkedIn DM puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       logn
     ];
-    mainProgram = "mautrix-linkedin";
   };
-})
+}
