From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opentelemetry-instrumentation-sqlalchemy: support SQLAlchemy 2.1
Date: Fri, 25 Dec 2026 01:09:07 +0000
Message-ID: <607096.patch.b87c95eec44e@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096/commits/b87c95eec44e0f568173b3a1a7c2ab36871145e7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow SQLAlchemy 2.1 by backporting upstream constraint change.

Assisted-by: Devin SWE-2.1
---
 .../opentelemetry-instrumentation-sqlalchemy/default.nix  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
index f17e6bb9a2ec..35a993d187be 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
@@ -24,8 +24,16 @@ buildPythonPackage {
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlalchemy";
 
+  postPatch = ''
+    sed -i -E 's/sqlalchemy >= 1\.0\.0, < [0-9.]+/sqlalchemy >= 1.0.0/' src/opentelemetry/instrumentation/sqlalchemy/package.py
+  '';
+
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [
+    "sqlalchemy"
+  ];
+
   dependencies = [
     opentelemetry-api
     opentelemetry-instrumentation
