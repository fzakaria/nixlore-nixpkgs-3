From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 20:06:17 +0000
Message-ID: <63092.r250244785@nixpkgs.nixlore.dev>
In-Reply-To: <63092@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#pullrequestreview-250244785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've built everything successfully for all interpreters in nixpkgs :sparkle:

Managed to fix the tests for `toggl-cli` by skipping one's that still somehow needed network access
(probably needs to be fixed upstream)
```diff
diff --git a/pkgs/development/python-modules/toggl-cli/default.nix b/pkgs/development/python-modules/toggl-cli/default.nix
index c44b42b6f2a..5c851fdb475 100644
--- a/pkgs/development/python-modules/toggl-cli/default.nix
+++ b/pkgs/development/python-modules/toggl-cli/default.nix
@@ -24,11 +24,18 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pbr twine ];
   checkInputs = [ pbr pytest pytestcov pytest-mock faker factory_boy ];
 
-  # FIXME: fix tests
-  doCheck = false;
+  preCheck = ''
+     export TOGGL_API_TOKEN=your_api_token
+     export TOGGL_PASSWORD=toggl_password
+     export TOGGL_USERNAME=user@example.com
+  '';
 
   checkPhase = ''
-   pytest -m "not premium" tests/unit
+    runHook preCheck
+
+    pytest -k "not premium and not TestDateTimeType and not TestDateTimeField" tests/unit --maxfail=20
+
+    runHook postCheck
   '';
 
   propagatedBuildInputs = [

```
Also pr'd something for the readchar pin in inquirer https://github.com/magmax/python-inquirer/pull/77

Following comments are just some expression cleanup.
