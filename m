From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etebase-server: update to 0.15.1
Date: Mon, 14 Dec 2026 18:42:08 +0000
Message-ID: <602424.patch.59198e3eb2b9@nixpkgs.nixlore.dev>
In-Reply-To: <602424@nixpkgs.nixlore.dev>
References: <602424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602424/commits/59198e3eb2b940b4cc594fbda1fa07f73e40a571
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etebase-server/package.nix | 59 +++++++++++++---------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/et/etebase-server/package.nix b/pkgs/by-name/et/etebase-server/package.nix
index 1308919281c0..bd13ac0030c8 100644
--- a/pkgs/by-name/et/etebase-server/package.nix
+++ b/pkgs/by-name/et/etebase-server/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3,
+  redisTestHook,
   withLdap ? false,
   withPostgres ? true,
   nix-update-script,
@@ -10,54 +11,66 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "etebase-server";
-  version = "0.14.2";
-  format = "setuptools";
+  version = "0.15.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W2u/d8X8luOzgy1CLNgujnwaoO1pR1QO1Ma7i4CGkdU=";
+    hash = "sha256-D6x9nYAdr0l3I+sBhuxO3CvG3zW+9x1AQ10iIK62oPk=";
   };
 
   patches = [ ./secret.patch ];
 
-  doCheck = false;
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs =
+  dependencies =
     with python3.pkgs;
     [
       aiofiles
-      django
+      django_5
       fastapi
       msgpack
+      pydantic
       pynacl
       redis
-      uvicorn
-      websockets
-      watchfiles
-      uvloop
-      pyyaml
-      python-dotenv
-      httptools
       typing-extensions
+      uvicorn
     ]
+    ++ uvicorn.optional-dependencies.standard
     ++ lib.optional withLdap python-ldap
     ++ lib.optional withPostgres psycopg2;
 
   postInstall = ''
-    mkdir -p $out/bin $out/lib
-    cp manage.py $out/bin/etebase-server
-    wrapProgram $out/bin/etebase-server --prefix PYTHONPATH : "$PYTHONPATH"
-    chmod +x $out/bin/etebase-server
+    install -Dm755 manage.py $out/bin/etebase-server
+  '';
+
+  nativeCheckInputs = [
+    redisTestHook
+  ]
+  ++ (with python3.pkgs; [
+    httpx2
+    pytest-django
+    pytestCheckHook
+  ]);
+
+  # settings.py needs a config file providing secret_file (see secret.patch)
+  preCheck = ''
+    printf '[global]\nsecret_file = %s\n' "$TMPDIR/secret.txt" > "$TMPDIR/etebase-server.ini"
+    export ETEBASE_EASY_CONFIG_PATH="$TMPDIR/etebase-server.ini"
+    export REDIS_SOCKET="$NIX_BUILD_TOP/redis.sock"
+    export ETEBASE_TEST_REDIS_URI="unix://$REDIS_SOCKET"
   '';
 
-  passthru.updateScript = nix-update-script { };
-  passthru.python = python3;
-  # PYTHONPATH of all dependencies used by the package
-  passthru.pythonPath = python3.pkgs.makePythonPath finalAttrs.propagatedBuildInputs;
-  passthru.tests = {
-    nixosTest = nixosTests.etebase-server;
+  pythonImportsCheck = [ "etebase_server" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    python = python3;
+    # PYTHONPATH of all dependencies used by the package
+    pythonPath = python3.pkgs.makePythonPath finalAttrs.passthru.dependencies;
+    tests.nixosTest = nixosTests.etebase-server;
   };
 
   meta = {
