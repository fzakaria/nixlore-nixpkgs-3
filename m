From: "Alexei Pastuchov" <info@maximka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ionosctl: init at 6.10.5
Date: Thu, 24 Jul 2025 17:37:14 +0000
Message-ID: <428115.patch.5fa3eb36aa97@nixpkgs.nixlore.dev>
In-Reply-To: <428115@nixpkgs.nixlore.dev>
References: <428115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428115/commits/5fa3eb36aa97b5dcf8c46c76275bc99a4fba99e6
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/io/ionosctl/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/io/ionosctl/package.nix

diff --git a/pkgs/by-name/io/ionosctl/package.nix b/pkgs/by-name/io/ionosctl/package.nix
new file mode 100644
index 000000000000..b1c42dfda6b3
--- /dev/null
+++ b/pkgs/by-name/io/ionosctl/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ionosctl";
+  version = "6.10.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ionos-cloud";
+    repo = "ionosctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lyUJeGsV7pyhm4auAFwkL9MIH8rhLyn7b9LjYz5aW3k=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/ionos-cloud/ionosctl/v6/internal/version.Version=${finalAttrs.version}"
+    "-X=github.com/ionos-cloud/ionosctl/v6/internal/version.Label=release"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to manage your IONOS Cloud resources";
+    homepage = "https://github.com/ionos-cloud/ionosctl";
+    changelog = "https://github.com/ionos-cloud/ionosctl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.p-alik ];
+    mainProgram = "ionosctl";
+    platforms = lib.platforms.unix;
+  };
+})
