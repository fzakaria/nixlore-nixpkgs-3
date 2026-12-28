From: "Gil Rodrigues" <g@gildrb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allo: init at 1.2.5
Date: Mon, 28 Dec 2026 10:22:39 +0000
Message-ID: <608407.patch.39a9d072b73d@nixpkgs.nixlore.dev>
In-Reply-To: <608407@nixpkgs.nixlore.dev>
References: <608407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608407/commits/39a9d072b73d430dccd5958c576bdd184edc6da5
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Eukhe (Qwen4-35B-A3B)
---
 maintainers/maintainer-list.nix  |  5 ++++
 pkgs/by-name/al/allo/package.nix | 39 ++++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/al/allo/package.nix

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
diff --git a/pkgs/by-name/al/allo/package.nix b/pkgs/by-name/al/allo/package.nix
new file mode 100644
index 000000000000..96fef28a41e4
--- /dev/null
+++ b/pkgs/by-name/al/allo/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "allo";
+  version = "1.2.5";
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "joshpuckett";
+    repo = "allo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uVcH0rLcOy1HPGP/pRxKk+ViuzDUbmwQcA1yv7ir/kY=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ installFonts ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Allo typeface";
+    homepage = "https://github.com/joshpuckett/allo";
+    changelog = "https://github.com/joshpuckett/allo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.gildrb ];
+    platforms = lib.platforms.all;
+  };
+})
