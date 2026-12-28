From: "Gil Rodrigues" <g@gildrb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obel-mono: init at 1.004
Date: Mon, 28 Dec 2026 10:22:42 +0000
Message-ID: <608408.patch.9a0ae3f19147@nixpkgs.nixlore.dev>
In-Reply-To: <608408@nixpkgs.nixlore.dev>
References: <608408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608408/commits/9a0ae3f19147875a5f33d3d645b3d5ec86bfba53
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Eukhe (Qwen4-35B-A3B)
---
 maintainers/maintainer-list.nix       |  5 +++++
 pkgs/by-name/ob/obel-mono/package.nix | 28 +++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ob/obel-mono/package.nix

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
diff --git a/pkgs/by-name/ob/obel-mono/package.nix b/pkgs/by-name/ob/obel-mono/package.nix
new file mode 100644
index 000000000000..f2ae437ac0bd
--- /dev/null
+++ b/pkgs/by-name/ob/obel-mono/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "obel-mono";
+  version = "1.004";
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://typographic.systems/download/ObelMono-${finalAttrs.version}-ttf.zip";
+    hash = "sha256-9rnpFs9QKpBF9BpItYAEoGqXSlTSBOGx/w3Co3zT9yg=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Monospace font for terminals, editors and agents";
+    homepage = "https://typographic.systems/obel-mono";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.gildrb ];
+    platforms = lib.platforms.all;
+  };
+})
