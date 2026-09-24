From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gramps-web: init at 26.12.0
Date: Thu, 24 Sep 2026 10:48:26 +0000
Message-ID: <566475.patch.27576b8bca34@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/27576b8bca34dbed1d4e6fbb6cc8926ded77ed5f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gramps-project/gramps-web
---
 pkgs/by-name/gr/gramps-web/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gr/gramps-web/package.nix

diff --git a/pkgs/by-name/gr/gramps-web/package.nix b/pkgs/by-name/gr/gramps-web/package.nix
new file mode 100644
index 000000000000..edc790e72561
--- /dev/null
+++ b/pkgs/by-name/gr/gramps-web/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "gramps-web";
+  version = "26.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps-web";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5H49k9d6aLvfH/MpPdBOhb0YC9V4UfZ9Z+Bbht1I5EU=";
+  };
+
+  npmDepsHash = "sha256-nl32N0rK9XqycysX+xL+V0JUbIlWptRZZmrwSj65l6Q=";
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source online genealogy system, the frontend of Gramps Web";
+    homepage = "https://www.grampsweb.org/";
+    changelog = "https://github.com/gramps-project/gramps-web/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      jk
+    ];
+  };
+})
