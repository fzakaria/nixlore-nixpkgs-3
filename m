From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] froide-animal: init at 0-unstable-2026-12-23
Date: Wed, 23 Dec 2026 14:35:42 +0000
Message-ID: <606442.patch.5228d0f92d0a@nixpkgs.nixlore.dev>
In-Reply-To: <606442@nixpkgs.nixlore.dev>
References: <606442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606442/commits/5228d0f92d0a8e8b98f711f54f28270c10a65f63
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/fr/froide-animal/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fr/froide-animal/package.nix

diff --git a/pkgs/by-name/fr/froide-animal/package.nix b/pkgs/by-name/fr/froide-animal/package.nix
new file mode 100644
index 000000000000..ce0b8abdfa14
--- /dev/null
+++ b/pkgs/by-name/fr/froide-animal/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchzip,
+  froide,
+  django-amenities ? froide.python.pkgs.django-amenities,
+}:
+
+let
+  python = froide.python;
+
+  dependencies = [
+    django-amenities
+  ]
+  ++ (with python.pkgs; [
+    geopy
+    python-dateutil
+    requests
+  ]);
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "froide-animal";
+  version = "0-unstable-2026-12-23";
+  pyproject = true;
+
+  src = fetchzip {
+    url = "https://git.project-insanity.org/onny/froide-animal/archive/de0749e17cb5d127a1a8501e52db0fb6821f49fb.tar.gz";
+    hash = "sha256-N1lFUMcJP4/zURosPdLEA2NNvd+KCtScJ1OdJUNsfS4=";
+  };
+
+  build-system = with python.pkgs; [ setuptools ];
+
+  inherit dependencies;
+
+  postInstall = ''
+    cp -r froide_animal/templates froide_animal/static $out/${python.sitePackages}/froide_animal/
+  '';
+
+  passthru = {
+    inherit python dependencies;
+    pythonPath = python.pkgs.makePythonPath dependencies;
+    froideApp = "froide_animal.apps.FroideAnimalConfig";
+    froideUrls = "froide_animal.urls";
+    froideInstalledApps = [ "django_amenities" ];
+    froideSettings = "froide_animal.amenities";
+  };
+
+  meta = {
+    description = "Froide app for requesting animal welfare inspection reports";
+    homepage = "https://git.project-insanity.org/onny/froide-animal";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.onny ];
+  };
+})
