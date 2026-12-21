From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bine: init at 0.10.2
Date: Mon, 21 Dec 2026 11:27:41 +0000
Message-ID: <605455.patch.d0609b03d871@nixpkgs.nixlore.dev>
In-Reply-To: <605455@nixpkgs.nixlore.dev>
References: <605455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605455/commits/d0609b03d871b06d3739abe00ec146b8a6f92dc8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bine/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bi/bine/package.nix

diff --git a/pkgs/by-name/bi/bine/package.nix b/pkgs/by-name/bi/bine/package.nix
new file mode 100644
index 000000000000..17abe0a27701
--- /dev/null
+++ b/pkgs/by-name/bi/bine/package.nix
@@ -0,0 +1,39 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bine";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "hymkor";
+    repo = "bine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FhwceePOsppyj7CzApIzpjWVB8iciWOYXVZNRoZhe9E=";
+  };
+
+  vendorHash = "sha256-j8M/gBIFeow+RJjh5ZDXVNnkbJ+qbIZ5XeW+06yiWTM=";
+
+  __structuredAttrs = true;
+
+  ldflags = [ "-s" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/hymkor/bine/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Fast terminal hex editor for large files and pipelines";
+    homepage = "https://github.com/hymkor/bine";
+    license = lib.licenses.mit;
+    mainProgram = "bine";
+    maintainers = with lib.maintainers; [ yiyu ];
+  };
+})
