From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] oneuptime-cli: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:34 +0000
Message-ID: <561283.patch.98d8b250d819@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/98d8b250d81925dee27ca515e063c97565c493f6
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneuptime-cli/package.nix | 66 +++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-cli/package.nix

diff --git a/pkgs/by-name/on/oneuptime-cli/package.nix b/pkgs/by-name/on/oneuptime-cli/package.nix
new file mode 100644
index 000000000000..5d74ea32b995
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-cli/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs_26,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-cli";
+  version = "18.7.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-gqjUg10qR8oEMPdtTlbCnl1nY56aNYto5l0kALdFWL8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/CLI";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-0fI/aZl+MqvrI07h1fdWWVfGob/S1hpyeCqv0FZ48rU=";
+
+  # unpackPhase only makes sourceRoot writable, and Common sits outside it.
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  # CLI depends on Common as `file:../Common`, so npm symlinks it rather than installing it.
+  # The esbuild bundle resolves Common's imports from Common's own node_modules.
+  preBuild = ''
+    (
+      cd ../Common
+      export npmDeps=${
+        fetchNpmDeps {
+          name = "oneuptime-common-npm-deps-${finalAttrs.version}";
+          src = "${finalAttrs.src}/packages/Common";
+          hash = "sha256-/2s0V0M3FrIkxNQJMieJOYcbwjT3BGde8AZNKmQJXlk=";
+        }
+      }
+      npmConfigHook
+    )
+  '';
+
+  # `npm pack` would run prepack, which builds the bundle a second time.
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Command-line interface for managing OneUptime resources";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime";
+    platforms = lib.platforms.linux;
+  };
+})
