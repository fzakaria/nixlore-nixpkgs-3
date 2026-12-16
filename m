From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gvoice: init at 26.12
Date: Wed, 16 Dec 2026 19:14:54 +0000
Message-ID: <603357.patch.1746943e236f@nixpkgs.nixlore.dev>
In-Reply-To: <603357@nixpkgs.nixlore.dev>
References: <603357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603357/commits/1746943e236f8911b35e2d0b7b2845f48250fd87
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gvoice/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-gvoice/package.nix

diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
new file mode 100644
index 000000000000..241bf3917805
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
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
+  pname = "mautrix-gvoice";
+  tag = "v0.2612.0";
+  version = "26.12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "gvoice";
+    tag = finalAttrs.tag;
+    hash = "sha256-ebPtplw438zx+KLCrg7WvU3BDYBoP7YjhJcDRgL8Fwc=";
+  };
+
+  vendorHash = "sha256-4xiw/jL6mSablGsqV14CPuLOP6vst/kxhbS80mLdrCU=";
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
+    homepage = "https://github.com/mautrix/gvoice";
+    description = "Matrix-Google Voice DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-gvoice";
+  };
+})
