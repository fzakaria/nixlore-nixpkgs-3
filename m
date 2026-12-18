From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.opentelemetry-instrumentation-sqlalchemy: support SQLAlchemy 2.1
Date: Fri, 18 Dec 2026 23:03:15 +0000
Message-ID: <604439.patch.57bf76625010@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/57bf7662501098b65e8ac8a9391c4754550f90a1
X-GitHub-Login: Merded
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
