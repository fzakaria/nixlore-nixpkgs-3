From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuze: init at 0.5.2
Date: Tue, 08 Dec 2026 15:11:50 +0000
Message-ID: <599378.patch.895f080db632@nixpkgs.nixlore.dev>
In-Reply-To: <599378@nixpkgs.nixlore.dev>
References: <599378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599378/commits/895f080db6325191f73f30f2553f87fd267df809
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuze/package.nix | 77 ++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuze/package.nix

diff --git a/pkgs/by-name/nu/nuze/package.nix b/pkgs/by-name/nu/nuze/package.nix
new file mode 100644
index 000000000000..2b70a223e190
--- /dev/null
+++ b/pkgs/by-name/nu/nuze/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libgit2,
+  zstd,
+  openssl,
+  sqlite,
+  versionCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nuze";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "ZettaScaleLabs";
+    repo = "nuze";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XSyqzcvLiMcHTRDL+E265awxFpAT9Hrvu5DBxVDZM14=";
+  };
+
+  cargoHash = "sha256-g1MAUJ/6/3yyfKrIkGSAQTTRc2BWvi0CQdKFrFa8mTc=";
+
+  buildInputs = [
+    libgit2
+    openssl
+    sqlite
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      help = testers.runCommand {
+        name = "nuze-help";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          nuze --help
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    description = "Nu shell for Zenoh";
+    homepage = "https://github.com/ZettaScaleLabs/nuze";
+    changelog = "https://github.com/ZettaScaleLabs/nuze/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      epl20
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "nuze";
+  };
+})
