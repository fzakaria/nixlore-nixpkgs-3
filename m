From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openshell-gateway: ship the Podman driver
Date: Fri, 25 Dec 2026 13:39:46 +0000
Message-ID: <607220.patch.2a1ea7e92fb1@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/2a1ea7e92fb1ce47a25b21357ccc5354cb951c88
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133946.QO4Nu6L12HC4rb0fBbfs5K5MndX_3hpgcZvKSHFQEzc@z>

Since 0.1.14 the gateway launches the driver as a subprocess. Without it,
any configuration that selects Podman fails preflight as "malformed".
Run that preflight in the install check.

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 pkgs/by-name/op/openshell-gateway/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/op/openshell-gateway/package.nix b/pkgs/by-name/op/openshell-gateway/package.nix
index 86479e52cdf1..e758887992ea 100644
--- a/pkgs/by-name/op/openshell-gateway/package.nix
+++ b/pkgs/by-name/op/openshell-gateway/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   aws-lc,
   openshell,
+  openshell-driver-podman,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   cacert,
@@ -57,8 +58,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSHELL_IMAGE_TAG = finalAttrs.version;
 
+  # the gateway launches compute drivers as subprocesses from its libexec
+  postInstall = ''
+    mkdir -p $out/libexec/openshell
+    ln -s ${lib.getExe openshell-driver-podman} $out/libexec/openshell/
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
+  postInstallCheck = ''
+    printf '[openshell]\nversion = 2\n[openshell.gateway]\ncompute_driver = "podman"\n' > gateway.toml
+    $out/bin/openshell-gateway config preflight --path "$PWD/gateway.toml"
+  '';
 
   meta = {
     inherit (openshell.meta) homepage license maintainers;
