From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zword: init at 0.2.6
Date: Sun, 27 Dec 2026 21:27:47 +0000
Message-ID: <608227.patch.2f18be15c5cf@nixpkgs.nixlore.dev>
In-Reply-To: <608227@nixpkgs.nixlore.dev>
References: <608227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608227/commits/2f18be15c5cf2ac3915f726ba2942b0861c92928
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zword/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/zw/zword/package.nix

diff --git a/pkgs/by-name/zw/zword/package.nix b/pkgs/by-name/zw/zword/package.nix
new file mode 100644
index 000000000000..4c89033c93bf
--- /dev/null
+++ b/pkgs/by-name/zw/zword/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zword";
+  version = "0.2.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sai2fast";
+    repo = "zword";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fhxv1oN19VHZGEe8hWqsMWZ15qup0VNchSjcZRsqRtQ=";
+  };
+
+  cargoHash = "sha256-D+9b2kVzApvc/tepJ5rt8/zxG39BMSKO0gZ9PV9piVo=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "zword"
+    "--bin"
+    "zword-mcp"
+  ];
+
+  # Full test suite compiles a 5896-test lib harness + 114 integration 
+  # test binaries, and path-trust tests fail in the Nix Linux sandbox
+  # where `/` is owned by overflowuid (65534).
+  cargoTestFlags = [
+    "--test"
+    "cli"
+    "--test"
+    "cli_entry"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The reverse engineering engine built for AI agents. Decompile whole binaries in seconds; every answer is backed by the original bytes";
+    homepage = "https://github.com/sai2fast/zword";
+    changelog = "https://github.com/sai2fast/zword/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "zword";
+  };
+})
