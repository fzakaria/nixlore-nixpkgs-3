From: "Gil Rodrigues" <g@gildrb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katagami: init at 2.0.1
Date: Mon, 28 Dec 2026 10:22:37 +0000
Message-ID: <608406.patch.09a1b767c42b@nixpkgs.nixlore.dev>
In-Reply-To: <608406@nixpkgs.nixlore.dev>
References: <608406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608406/commits/09a1b767c42b0503907f632efef32a0974501266
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Eukhe (Qwen4-35B-A3B)
---
 maintainers/maintainer-list.nix      |  5 +++++
 pkgs/by-name/ka/katagami/package.nix | 33 ++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ka/katagami/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9245ff4ed7f1..7cf08f6fda04 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10848,6 +10848,11 @@
       }
     ];
   };
+  gildrb = {
+    name = "Gil Rodrigues";
+    github = "gildrb";
+    githubId = 173549478;
+  };
   gilice = {
     email = "gilice@proton.me";
     github = "algorithmiker";
diff --git a/pkgs/by-name/ka/katagami/package.nix b/pkgs/by-name/ka/katagami/package.nix
new file mode 100644
index 000000000000..36642514cf6f
--- /dev/null
+++ b/pkgs/by-name/ka/katagami/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "katagami";
+  version = "2.0.1";
+  __structuredAttrs = true;
+
+  # The full family: Sans, Round, Text, Serif and Mono in every script the
+  # release covers, CJK included. Per-script zips are the same files split up.
+  src = fetchzip {
+    url = "https://github.com/Kevin-Liu-01/Katagami/releases/download/v${finalAttrs.version}/Katagami-${finalAttrs.version}.zip";
+    hash = "sha256-8Ig0es6RoalcPKqxKrTKGxokMlPmA6vkEc279cIuUOw=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ installFonts ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Katagami type family: Sans, Round, Text, Serif and Mono";
+    homepage = "https://katagami.kevinliu.studio";
+    changelog = "https://github.com/Kevin-Liu-01/Katagami/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.gildrb ];
+    platforms = lib.platforms.all;
+  };
+})
