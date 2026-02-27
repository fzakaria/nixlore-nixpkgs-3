From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlacodegen: init at 5.0.2
Date: Fri, 27 Feb 2026 22:11:20 +0000
Message-ID: <494996.patch.aafdbae42d5f@nixpkgs.nixlore.dev>
In-Reply-To: <494996@nixpkgs.nixlore.dev>
References: <494996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494996/commits/aafdbae42d5f68dc2a9c0f4de86261f18b0870ff
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlacodegen/default.nix    | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlacodegen/default.nix

diff --git a/pkgs/development/python-modules/sqlacodegen/default.nix b/pkgs/development/python-modules/sqlacodegen/default.nix
new file mode 100644
index 000000000000..7aa423aef053
--- /dev/null
+++ b/pkgs/development/python-modules/sqlacodegen/default.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  geoalchemy2,
+  inflect,
+  lib,
+  mysql-connector-python,
+  nix-update-script,
+  pgvector,
+  psycopg,
+  pymssql,
+  pytestCheckHook,
+  setuptools-scm,
+  sqlalchemy-citext,
+  sqlalchemy,
+  sqlmodel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sqlacodegen";
+  version = "5.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "agronholm";
+    repo = "sqlacodegen";
+    tag = finalAttrs.version;
+    hash = "sha256-32JuyDP1NE5PcFXbC8R2KSVDS6h9o9yG1e5B7wLhfvo=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    inflect
+    sqlalchemy
+  ];
+
+  nativeBuildInputs = [
+    geoalchemy2
+    pgvector
+    sqlalchemy-citext
+    sqlmodel
+  ];
+
+  nativeCheckInputs = [
+    mysql-connector-python
+    psycopg
+    pymssql
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "sqlacodegen" ];
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Reads the structure of an existing database and generates the appropriate SQLAlchemy model code";
+    homepage = "https://github.com/agronholm/sqlacodegen";
+    changelog = "https://github.com/agronholm/sqlacodegen/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gaelj ];
+    mainProgram = "sqlacodegen";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 093585a6c842..98a6d8cd2a21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20355,6 +20355,8 @@ self: super: with self; {
 
   sqids = callPackage ../development/python-modules/sqids { };
 
+  sqlacodegen = callPackage ../development/python-modules/sqlacodegen { };
+
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
   sqlalchemy-adapter = callPackage ../development/python-modules/sqlalchemy-adapter { };
