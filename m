From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] pythonPackages.cfscrape: init at 1.9.7
Date: Thu, 02 May 2019 16:23:50 +0000
Message-ID: <60775.patch.83f76c61b543@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/83f76c61b543cdcb90b15cbca3e6ba1f5397e867
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cfscrape/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/cfscrape/default.nix

diff --git a/pkgs/development/python-modules/cfscrape/default.nix b/pkgs/development/python-modules/cfscrape/default.nix
new file mode 100644
index 000000000000..b7590ba59446
--- /dev/null
+++ b/pkgs/development/python-modules/cfscrape/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, requests, lib }:
+
+buildPythonPackage rec {
+  pname = "cfscrape";
+  version = "1.9.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0fh97spqv69r0amcbjhhkl5nbjc2dmddsv91fw9lcbw7wrrc2zzs";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with lib; {
+    description = "A Python module to bypass Cloudflare's anti-bot page";
+    license = licenses.mit;
+    homepage = https://github.com/Anorov/cloudflare-scrape;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8057db69bdfd..2f83b517b01a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1403,6 +1403,8 @@ in {
   else
     callPackage ../development/python-modules/cherrypy/17.nix { };
 
+  cfscrape = callPackage ../development/python-modules/cfscrape { };
+
   cfgv = callPackage ../development/python-modules/cfgv { };
 
   cftime = callPackage ../development/python-modules/cftime {};
