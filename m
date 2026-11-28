From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.playwright: 1.64.0 -> 1.65.2
Date: Sat, 28 Nov 2026 12:04:20 +0000
Message-ID: <594554.patch.62a188609108@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/62a188609108bd17a870af9310501bb5cc3a9827
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120420.b8qcVkScHXwU2wJi72-sbEf_79undJ-dN-H2Pd2ZrpA@z>

---
 .../python-modules/playwright/default.nix     | 11 +++-------
 .../playwright/driver-location.patch          | 20 +++++++++++--------
 2 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index e7c432f7ec88..5e03f9ad4d14 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -19,7 +19,6 @@
 
   # dependencies
   greenlet,
-  pyee,
 
   python,
   nixosTests,
@@ -31,14 +30,14 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "playwright";
   # run ./pkgs/development/web/playwright/update.sh to update
-  version = "1.64.0";
+  version = "1.65.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BVgk+YS0CMVTmK1MQr3iEl+TQrGJXuhlYp4EG6Wd6PU=";
+    hash = "sha256-rG23k2iAmbl5jeHSd424ss/AdW502YqocFuQN8u1WGM=";
   };
 
   patches = [
@@ -77,12 +76,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "greenlet"
-    "pyee"
-  ];
-  dependencies = [
-    greenlet
-    pyee
   ];
+  dependencies = [ greenlet ];
 
   postInstall = ''
     ln -s ${driver} $out/${python.sitePackages}/playwright/driver
diff --git a/pkgs/development/python-modules/playwright/driver-location.patch b/pkgs/development/python-modules/playwright/driver-location.patch
index f32d16186feb..4377a79791bd 100644
--- a/pkgs/development/python-modules/playwright/driver-location.patch
+++ b/pkgs/development/python-modules/playwright/driver-location.patch
@@ -1,20 +1,24 @@
 diff --git a/playwright/_impl/_driver.py b/playwright/_impl/_driver.py
-index 22b53b8..43fdbd5 100644
 --- a/playwright/_impl/_driver.py
 +++ b/playwright/_impl/_driver.py
-@@ -23,14 +23,7 @@ from playwright._repo_version import version
+@@ -23,19 +23,7 @@ from playwright._repo_version import version
  
  
  def compute_driver_executable() -> Tuple[str, str]:
 -    driver_path = Path(inspect.getfile(playwright)).parent / "driver"
 -    cli_path = str(driver_path / "package" / "cli.js")
--    if sys.platform == "win32":
--        return (
--            os.getenv("PLAYWRIGHT_NODEJS_PATH", str(driver_path / "node.exe")),
--            cli_path,
+-    node_path = os.getenv("PLAYWRIGHT_NODEJS_PATH")
+-    if node_path:
+-        return (node_path, cli_path)
+-    bundled_node = driver_path / ("node.exe" if sys.platform == "win32" else "node")
+-    if not bundled_node.is_file():
+-        # The source distribution ships the driver without Node.js.
+-        raise Error(
+-            "This installation of Playwright does not include Node.js. "
+-            "Set PLAYWRIGHT_NODEJS_PATH pointing to Node.js executable."
 -        )
--    return (os.getenv("PLAYWRIGHT_NODEJS_PATH", str(driver_path / "node")), cli_path)
+-    return (str(bundled_node), cli_path)
 +    return "@nodejs@", "@driver@"
  
  
- def get_driver_env() -> dict:
+ def node_launch_error(executable: str, error: OSError) -> Error:
