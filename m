From: "lainiwa" <26632061+lainiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] altinity-mcp: init at 1.7.2
Date: Mon, 21 Dec 2026 02:09:10 +0000
Message-ID: <605312.patch.49b31b0a1f19@nixpkgs.nixlore.dev>
In-Reply-To: <605312@nixpkgs.nixlore.dev>
References: <605312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605312/commits/49b31b0a1f193aea325891ae91835b85e405e750
X-GitHub-Login: lainiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altinity-mcp/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/al/altinity-mcp/package.nix

diff --git a/pkgs/by-name/al/altinity-mcp/package.nix b/pkgs/by-name/al/altinity-mcp/package.nix
new file mode 100644
index 000000000000..bb9ace321552
--- /dev/null
+++ b/pkgs/by-name/al/altinity-mcp/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "altinity-mcp";
+  version = "1.7.2";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "Altinity";
+    repo = "altinity-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wG7cD0jHjJ7yubaPT3tmArYpd5J8yPGTdI+7y7mfr5I=";
+  };
+
+  vendorHash = "sha256-PIqwo4jyxb84MsB+FU7ij582WudNWAYZVm43eelK8uY=";
+
+  # Allow localhost binding in tests on Darwin sandbox (TestJWERejectedBeforeConnection uses httptest).
+  __darwinAllowLocalNetworking = true;
+
+  # Integration tests download ClickHouse or extract it from a Docker image.
+  checkFlags = [ "-short" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv "$out/bin/jwe_auth" "$out/bin/jwe-token-generator"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "altinity-mcp";
+    maintainers = with lib.maintainers; [ lainiwa ];
+    description = "Model Context Protocol (MCP) server for ClickHouse";
+    homepage = "https://github.com/Altinity/altinity-mcp";
+    changelog = "https://github.com/Altinity/altinity-mcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+  };
+
+})
