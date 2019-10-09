From: "Liam Diprose" <ldi30@uclive.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.aioinflux: init at 0.9.0
Date: Wed, 09 Oct 2019 08:23:14 +0000
Message-ID: <70840.patch.6d641f303240@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840/commits/6d641f30324008b8be6d40657a407880c7ce2853
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioinflux/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +--
 2 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/aioinflux/default.nix

diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
new file mode 100644
index 000000000000..dcebd5eb28d2
--- /dev/null
+++ b/pkgs/development/python-modules/aioinflux/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pytz
+, aiohttp
+, ciso8601
+, pandas
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "aioinflux";
+  version = "0.9.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "gusutabopb";
+    repo = "aioinflux";
+    rev = "v${version}";
+    sha256 = "0cvzkd05i8bzh76m75s7na2gb0kh5msyyz60ajxpj2by9x6qkxmc";
+  };
+
+  propagatedBuildInputs = [ aiohttp pytz ciso8601 pandas ];
+
+  # Tests require local networking so won't run in the sandbox
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Asynchronous Python client for InfluxDB";
+    homepage = https://github.com/gusutabopb/aioinflux;
+    license = licenses.mit;
+    maintainers = with maintainers; [ liamdiprose ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 462e410322c7..5463cd70215b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -157,6 +157,8 @@ in {
 
   aioimaplib = callPackage ../development/python-modules/aioimaplib { };
 
+  aioinflux = callPackage ../development/python-modules/aioinflux { };
+
   aiolifx = callPackage ../development/python-modules/aiolifx { };
 
   aiolifx-effects = callPackage ../development/python-modules/aiolifx-effects { };
@@ -1643,8 +1645,6 @@ in {
 
   cmarkgfm = callPackage ../development/python-modules/cmarkgfm { };
 
-  circus = callPackage ../development/python-modules/circus {};
-
   ciso8601 = callPackage ../development/python-modules/ciso8601 { };
 
   colorcet = callPackage ../development/python-modules/colorcet { };
