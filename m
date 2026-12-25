From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openshell-sandbox: init at 0.1.14
Date: Fri, 25 Dec 2026 13:39:44 +0000
Message-ID: <607220.patch.3d46d69b0822@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/3d46d69b08229958524206ea3853e5953eb03e4a
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225133944.gbSv1USjK20LPT-Xdaum_9qwNWVfwoTo1-mGqJul4N4@z>

Static runtime that the OpenShell compute drivers mount into workload
containers. The drivers require its path since 0.1.14.

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 pkgs/by-name/op/openshell-sandbox/package.nix | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/op/openshell-sandbox/package.nix

diff --git a/pkgs/by-name/op/openshell-sandbox/package.nix b/pkgs/by-name/op/openshell-sandbox/package.nix
new file mode 100644
index 000000000000..dd8270bf46ce
--- /dev/null
+++ b/pkgs/by-name/op/openshell-sandbox/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  pkgsStatic,
+  openshell,
+  versionCheckHook,
+}:
+
+# the drivers mount this binary into arbitrary container images
+pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openshell-sandbox";
+  # the gateway and the sandbox must come from the same release
+  inherit (openshell) version src cargoHash;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkgsStatic.buildPackages.pkg-config
+    pkgsStatic.rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ pkgsStatic.aws-lc ];
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  cargoBuildFlags = [
+    "--package"
+    "openshell-sandbox"
+  ];
+
+  # the unit tests build libc::msghdr by literal, which does not compile on musl
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    inherit (openshell.meta)
+      changelog
+      homepage
+      license
+      maintainers
+      ;
+    description = "Static sandbox runtime that OpenShell compute drivers mount into workloads";
+    mainProgram = "openshell-sandbox";
+    platforms = lib.platforms.linux;
+  };
+})
