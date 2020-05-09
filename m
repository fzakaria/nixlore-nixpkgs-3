From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlflow-server: support additional packages for other database backends
Date: Sat, 09 May 2020 20:55:00 +0000
Message-ID: <87428.patch.39348c0a997e@nixpkgs.nixlore.dev>
In-Reply-To: <87428@nixpkgs.nixlore.dev>
References: <87428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87428/commits/39348c0a997e4137251dbcde3a0ad1afcd558459
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mlflow-server/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
index eb99fffeb169..c161d28593f3 100644
--- a/pkgs/servers/mlflow-server/default.nix
+++ b/pkgs/servers/mlflow-server/default.nix
@@ -1,4 +1,4 @@
-{lib, python3, writeText}:
+{lib, python3, writeText, additionalPackages ? []}:
 
 let
   py = python3.pkgs;
@@ -10,7 +10,8 @@ py.toPythonApplication
     propagatedBuildInputs = old.propagatedBuildInputs ++ [
       py.boto3
       py.mysqlclient
-    ];
+      py.psycopg2
+    ] ++ additionalPackages;
 
     postPatch = ''
       substituteInPlace mlflow/utils/process.py --replace \
