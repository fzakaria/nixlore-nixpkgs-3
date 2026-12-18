From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-twitter: init at 26.12
Date: Fri, 18 Dec 2026 22:13:32 +0000
Message-ID: <604427.patch.2cf745a42f43@nixpkgs.nixlore.dev>
In-Reply-To: <604427@nixpkgs.nixlore.dev>
References: <604427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604427/commits/2cf745a42f43089807d1035976e51c4d7a76eea1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f1c2d57b128de78d595788e6515373ee34b76fa)
---
 pkgs/by-name/ma/mautrix-twitter/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-twitter/package.nix

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
new file mode 100644
index 000000000000..65b1fea76793
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-twitter";
+  tag = "v0.2612.0";
+  version = "26.12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "twitter";
+    tag = finalAttrs.tag;
+    hash = "sha256-imHQstzCJxu+QdQoNTz4vzDmzZSGgVj5qijrua5N2OU=";
+  };
+
+  vendorHash = "sha256-dkPsNG0EzEf8eI/jLRvY9AutA0M22KLLgN4MtiOENvE=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/twitter";
+    description = "Matrix-Twitter DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-twitter";
+  };
+})
