From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.opentelemetry-instrumentation-sqlalchemy: support SQLAlchemy 2.1
Date: Fri, 25 Dec 2026 01:09:07 +0000
Message-ID: <607096.patch.fc40bce2f063@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096/commits/fc40bce2f063f364ae91758b2645f0c90adbfe90
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow SQLAlchemy 2.1 by backporting upstream constraint change.

Assisted-by: Devin SWE-2.1
---
 .../opentelemetry-instrumentation-sqlalchemy/default.nix   | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
index f17e6bb9a2ec..215ef069d66c 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
@@ -24,6 +24,13 @@ buildPythonPackage {
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlalchemy";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "sqlalchemy >= 1.0.0, < 2.1.0" "sqlalchemy >= 1.0.0, < 2.2.0"
+    substituteInPlace src/opentelemetry/instrumentation/sqlalchemy/package.py \
+      --replace-fail "sqlalchemy >= 1.0.0, < 2.1.0" "sqlalchemy >= 1.0.0, < 2.2.0"
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [
