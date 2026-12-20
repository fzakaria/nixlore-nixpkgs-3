From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] futo-restic-proxy: init at 1.35.1
Date: Sun, 20 Dec 2026 02:00:33 +0000
Message-ID: <604904.patch.914c436f475b@nixpkgs.nixlore.dev>
In-Reply-To: <604904@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904/commits/914c436f475b33702459ec79b94808be4762123a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/futo-restic-proxy/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/fu/futo-restic-proxy/package.nix

diff --git a/pkgs/by-name/fu/futo-restic-proxy/package.nix b/pkgs/by-name/fu/futo-restic-proxy/package.nix
new file mode 100644
index 000000000000..0bd36bbb8237
--- /dev/null
+++ b/pkgs/by-name/fu/futo-restic-proxy/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "futo-restic-proxy";
+  version = "1.35.1";
+
+  src = fetchFromGitHub {
+    owner = "futo-org";
+    repo = "backups";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zfNwKIS85tZNRFIxa3rX9cDZhAv5ZL5JYQxeJdp9gnU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/restic-proxy";
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-Dulv8nGUTPN+kcNTEQNFK0AbIzR+SeF+MP+sHscOHA0=";
+
+  env.CGO_ENABLED = "0";
+
+  meta = {
+    homepage = "https://github.com/futo-org/backups";
+    changelog = "https://github.com/futo-org/backups/releases/tag/${finalAttrs.src.tag}";
+    description = "FUTO Backups is a multi-tenant backup service";
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.sfl;
+    maintainers = with lib.maintainers; [
+      tebriel
+    ];
+    mainProgram = "restic-proxy";
+  };
+})
