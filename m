From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merchant: init at 1.0.5
Date: Mon, 21 Dec 2026 11:21:30 +0000
Message-ID: <605452.patch.b2176d402452@nixpkgs.nixlore.dev>
In-Reply-To: <605452@nixpkgs.nixlore.dev>
References: <605452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605452/commits/b2176d4024520a1f9ae6e9edc073d66173fc1687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merchant/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/me/merchant/package.nix

diff --git a/pkgs/by-name/me/merchant/package.nix b/pkgs/by-name/me/merchant/package.nix
new file mode 100644
index 000000000000..8b79b0887632
--- /dev/null
+++ b/pkgs/by-name/me/merchant/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "merchant";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "samgqroberts";
+    repo = "merchant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JY8+rwY533oanFgDKFaTByX9MkZwSV9Mkwc2LMjUv7k=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-2GUFwuTmNsHwuGwnL7+b6DzlXDEtNht07rD7kAd3vaQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Clone of the classic terminal UI game Drug Wars";
+    longDescription = ''
+      A clone of the classic terminal UI game Drug Wars, but now set
+      on a merchant ship in the 18th century.
+    '';
+    homepage = "https://github.com/samgqroberts/merchant";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "merchant";
+  };
+})
