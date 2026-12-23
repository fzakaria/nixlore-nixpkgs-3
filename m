From: "henristr" <strickerhenri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shr: init at 0.1.0
Date: Wed, 23 Dec 2026 13:25:23 +0000
Message-ID: <606407.patch.d8d7c0949187@nixpkgs.nixlore.dev>
In-Reply-To: <606407@nixpkgs.nixlore.dev>
References: <606407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606407/commits/d8d7c0949187b850a59763f7472d612d0e37431a
X-GitHub-Login: henristr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude.ai (Claude Sonnet 5.6)
---
 pkgs/by-name/sh/shr/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sh/shr/package.nix

diff --git a/pkgs/by-name/sh/shr/package.nix b/pkgs/by-name/sh/shr/package.nix
new file mode 100644
index 000000000000..d1301cecee00
--- /dev/null
+++ b/pkgs/by-name/sh/shr/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "shr";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "henristr";
+    repo = "shr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KI+qxsCLxhtwN/GabSFRhBOv5+7hEaz4AYoBXElBYh0=";
+  };
+
+  vendorHash = "sha256-Kn4kYlS+Y8+rJ8svfbx9aIDZBbqnh+XcPzKPxBZ9ZUA=";
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "simple http file sharing";
+    homepage = "https://github.com/henristr/shr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ henristr ];
+    mainProgram = "shr";
+  };
+})
