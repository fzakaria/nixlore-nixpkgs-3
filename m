From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gvoice: init at 26.12
Date: Wed, 16 Dec 2026 19:14:54 +0000
Message-ID: <603357.patch.72ccfccaa715@nixpkgs.nixlore.dev>
In-Reply-To: <603357@nixpkgs.nixlore.dev>
References: <603357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603357/commits/72ccfccaa715ee16956c1daf59778d08ca06f244
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gvoice/package.nix | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-gvoice/package.nix

diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
new file mode 100644
index 000000000000..05615a7ed85f
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  mautrix-gvoice,
+  testers,
+  # Setting this option to false will disable the use of goolm and force the use
+  # of libolm for end-to-end encryption. goolm has become the default upstream
+  # since December 2026.
+  withGoolm ? true,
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
+  buildInputs = (lib.optional (!withGoolm) olm);
+  tags = lib.optional (!withGoolm) "libolm";
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = mautrix-gvoice;
+      version = "v${finalAttrs.version}";
+    };
+  };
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
