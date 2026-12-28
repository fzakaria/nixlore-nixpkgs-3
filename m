From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vwsfriend: drop
Date: Mon, 28 Dec 2026 23:26:51 +0000
Message-ID: <608721.patch.66fc44411d0d@nixpkgs.nixlore.dev>
In-Reply-To: <608721@nixpkgs.nixlore.dev>
References: <608721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608721/commits/66fc44411d0d2309bec7b74b06a3a7900f112bb6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vw/vwsfriend/package.nix | 63 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/vw/vwsfriend/package.nix

diff --git a/pkgs/by-name/vw/vwsfriend/package.nix b/pkgs/by-name/vw/vwsfriend/package.nix
deleted file mode 100644
index 8e2ebf5931b3..000000000000
--- a/pkgs/by-name/vw/vwsfriend/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "vwsfriend";
-  version = "0.24.10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tillsteinbach";
-    repo = "VWsFriend";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-k2LHPjV6ndYpPemLlDBp8oi5ner9LG123FwKTRgqNsM=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/vwsfriend";
-
-  postPatch = ''
-    # we don't need pytest-runner, pylint, etc.
-    true > setup_requirements.txt
-
-    substituteInPlace requirements.txt \
-      --replace-fail psycopg2-binary psycopg2
-  '';
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  pythonRelaxDeps = true;
-
-  dependencies =
-    with python3.pkgs;
-    [
-      weconnect
-      hap-python
-      pypng
-      sqlalchemy
-      psycopg2
-      requests
-      werkzeug
-      flask
-      flask-login
-      flask-caching
-      wtforms
-      flask-wtf
-      flask-sqlalchemy
-      alembic
-      haversine
-    ]
-    ++ weconnect.optional-dependencies.Images
-    ++ hap-python.optional-dependencies.QRCode;
-
-  meta = {
-    changelog = "https://github.com/tillsteinbach/VWsFriend/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    description = "VW WeConnect visualization and control";
-    homepage = "https://github.com/tillsteinbach/VWsFriend";
-    license = lib.licenses.mit;
-    mainProgram = "vwsfriend";
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7f04f03469da..408d486d31b0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3040,6 +3040,7 @@ mapAliases {
   vtk_9_withQt5 = throw "'vtk_9_withQt5' has been removed, Consider using 'vtkWithQt6' instead."; # Added 2025-07-18
   vtkWithQt5 = throw "'vtkWithQt5' has been removed. Consider using 'vtkWithQt6' instead."; # Added 2025-09-06
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
+  vwsfriend = "'vwsfriend' has been removed because access to the WeConnect API was restricted"; # add 2026-12-28
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
   waifu2x-converter-cpp = throw "'waifu2x-converter-cpp' has been removed as it is unmaintained upstream"; # Added 2026-09-20
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
