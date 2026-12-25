From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] any2nix-api: init at 0.1.5
Date: Fri, 25 Dec 2026 20:02:30 +0000
Message-ID: <607358.patch.3ea20a5fdcfd@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/3ea20a5fdcfd3edc284a315fcd3261fa334fe50c
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-api/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-api/package.nix

diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
new file mode 100644
index 000000000000..fab3b2c8c8de
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-api/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromTangled,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-api";
+  version = "0.1.5";
+  __structuredAttrs = true;
+  src = fetchFromTangled {
+    did = "did:plc:6apx5fp53feyw3wp45cs3qm3";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-RfRxb1nSWbrLBt1/Pqu4wcqPlNac94J6GhtwWUzqxYg=";
+  };
+  cargoHash = "sha256-k+7FXcyn5hdW3da9xFMePaZZ90ET3zrq0HtSHgGdS0I=";
+  buildAndTestSubdir = "any2nix-api";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=${finalAttrs.pname}-v(.*)" ];
+  };
+  meta = {
+    description = "JSON-based API for translating from different formats to Nix";
+    homepage = "https://tangled.org/gs-101.dev/any2nix";
+    changelog = "https://tangled.org/gs-101.dev/any2nix/tags/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix-api";
+    maintainers = with lib.maintainers; [
+      gs-101
+    ];
+  };
+})
