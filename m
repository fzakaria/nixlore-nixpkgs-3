From: "nicolonic" <50383746+nicolonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autotouch: init at 0.2.0
Date: Mon, 14 Dec 2026 22:49:15 +0000
Message-ID: <602533.patch.fa91dc940550@nixpkgs.nixlore.dev>
In-Reply-To: <602533@nixpkgs.nixlore.dev>
References: <602533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602533/commits/fa91dc94055047eb493b4e60fad85f5a18f0cbaa
X-GitHub-Login: nicolonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214224915.pStgXvZNQfRfRmxQcTOgpksHit3snXmpy1mSI7RZuus@z>

---
 pkgs/by-name/au/autotouch/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/au/autotouch/package.nix

diff --git a/pkgs/by-name/au/autotouch/package.nix b/pkgs/by-name/au/autotouch/package.nix
new file mode 100644
index 000000000000..9a4c65adbca0
--- /dev/null
+++ b/pkgs/by-name/au/autotouch/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "autotouch";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Autotouch-AI";
+    repo = "autotouch-go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NkrMlhoppZYFrxdiuaA4FLrglxGhOZkUQ0mSWbPpnpE=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/autotouch" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line interface for the Autotouch AI REST API";
+    homepage = "https://www.autotouch.ai";
+    changelog = "https://github.com/Autotouch-AI/autotouch-go/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicolonic ];
+    mainProgram = "autotouch";
+  };
+})
