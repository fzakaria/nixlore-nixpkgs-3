From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-linkedin: init at 26.11
Date: Fri, 18 Dec 2026 22:13:26 +0000
Message-ID: <604426.patch.cf674495971e@nixpkgs.nixlore.dev>
In-Reply-To: <604426@nixpkgs.nixlore.dev>
References: <604426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604426/commits/cf674495971e0937f67df116629affb0cb35ec8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0275c1376547d28f82cb67891f5bb7970f9c249)
---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-linkedin/package.nix

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
new file mode 100644
index 000000000000..18e27a03c695
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-linkedin";
+  tag = "v0.2611.0";
+  version = "26.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "linkedin";
+    tag = finalAttrs.tag;
+    hash = "sha256-If4IipwjrFEfAy84Ea2QWnynlbAHalX2vf3CszQaPYg=";
+  };
+
+  vendorHash = "sha256-mjL+Dyq/f1A1nShVXo0TH5VxuVFNvsG45OnUSfpW6O0=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  # will become the default at the next release, other bridges already use it
+  tags = [ "goolm" ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/linkedin";
+    description = "Matrix-LinkedIn DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-linkedin";
+  };
+})
