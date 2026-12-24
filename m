From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqsniff: init at 0.3.0
Date: Thu, 24 Dec 2026 21:53:04 +0000
Message-ID: <607055.patch.eed414d6b2f1@nixpkgs.nixlore.dev>
In-Reply-To: <607055@nixpkgs.nixlore.dev>
References: <607055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607055/commits/eed414d6b2f17897af6bfdd7057226e329a674fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to check if TLS and QUIC connections use post-quantum key
exchange

https://github.com/xydac/pqsniff
---
 pkgs/by-name/pq/pqsniff/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pq/pqsniff/package.nix

diff --git a/pkgs/by-name/pq/pqsniff/package.nix b/pkgs/by-name/pq/pqsniff/package.nix
new file mode 100644
index 000000000000..5c6140c1cc10
--- /dev/null
+++ b/pkgs/by-name/pq/pqsniff/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pqsniff";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xydac";
+    repo = "pqsniff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ug2zhLE+ePatzZWE0yyAgZuFoymwxDBYPX5yt7glafM=";
+  };
+
+  cargoHash = "sha256-hbJFq0QBBmdPtkC70JdGNfcAmNO26NSwg7rpk9ebrDk=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to check if TLS and QUIC connections use post-quantum key exchange";
+    homepage = "https://github.com/xydac/pqsniff";
+    changelog = "https://github.com/xydac/pqsniff/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pqsniff";
+  };
+})
