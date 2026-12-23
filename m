From: "Sanjeev Kumar" <sanjeevkumar_s@srmap.edu.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kamel: init at 2.12.0
Date: Wed, 23 Dec 2026 05:09:55 +0000
Message-ID: <606277.patch.ea93a842062d@nixpkgs.nixlore.dev>
In-Reply-To: <606277@nixpkgs.nixlore.dev>
References: <606277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606277/commits/ea93a842062d41a58734f9f37605914d3daa2a57
X-GitHub-Login: knockknock10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223050955.uYJPg7-jKAYRFvN14zZBJfgfAuOGyaPIpGh9-xDTxqs@z>

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/ka/kamel/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ka/kamel/package.nix

diff --git a/pkgs/by-name/ka/kamel/package.nix b/pkgs/by-name/ka/kamel/package.nix
new file mode 100644
index 000000000000..bbc0bf55cb90
--- /dev/null
+++ b/pkgs/by-name/ka/kamel/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kamel";
+  version = "2.12.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "camel-k";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-buv8nRjPfSHSXa4TAaThee6a+l8tSfMJoc3U1N3HcDE=";
+  };
+
+  vendorHash = "sha256-MYqTOCKol3hrMJUw6zL0E27y3jVXOzh5pztkr+vWDPc=";
+
+  subPackages = [ "cmd/kamel" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-X github.com/apache/camel-k/v2/pkg/util/defaults.GitCommit=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line client for Apache Camel K";
+    homepage = "https://camel.apache.org/camel-k/";
+    changelog = "https://github.com/apache/camel-k/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "kamel";
+    maintainers = [ ];
+  };
+})
