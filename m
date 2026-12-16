From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-twitter: init at 26.12
Date: Wed, 16 Dec 2026 19:15:07 +0000
Message-ID: <603360.patch.ce4480729a21@nixpkgs.nixlore.dev>
In-Reply-To: <603360@nixpkgs.nixlore.dev>
References: <603360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603360/commits/ce4480729a215855cd2bf0eb21adee454430748a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-twitter/package.nix | 58 +++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-twitter/package.nix

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
new file mode 100644
index 000000000000..fa87d63f2391
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  mautrix-twitter,
+  testers,
+  # Setting this option to false will disable the use of goolm and force the use
+  # of libolm for end-to-end encryption. goolm has become the default upstream
+  # since December 2026.
+  withGoolm ? true,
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
+  buildInputs = (lib.optional (!withGoolm) olm);
+  tags = lib.optional (!withGoolm) "libolm";
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = mautrix-twitter;
+      version = "v${finalAttrs.version}";
+    };
+  };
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
