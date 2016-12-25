From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 25 Dec 2016 00:54:18 +0000
Message-ID: <21398.patch.77b90be3d261@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/77b90be3d261feddbf58f03900065f603fb23b39
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-unixsocket/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-unixsocket/default.nix

diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
new file mode 100644
index 000000000000..26dd5adad2ae
--- /dev/null
+++ b/pkgs/development/python-modules/requests-unixsocket/default.nix
@@ -0,0 +1,26 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage, isPy3k,
+urllib3, pytest, pytestpep8, waitress, requests, requests2
+}:
+
+buildPythonPackage rec {
+  pname = "requests-unixsocket";
+  name = "${pname}-${version}";
+  version = "0.1.5";
+  src = pkgs.fetchurl {
+    url = "mirror://pypi/r/${pname}/${name}.tar.gz";
+    sha256 = "0k19knydh0fzd7w12lfy18arl1ndwa0zln33vsb37yv1iw9w06x9";
+  };
+  doCheck = false;
+  checkPhase = ''
+    py.test
+  '';
+  meta = with stdenv.lib; {
+    description = "Use requests to talk HTTP via a UNIX domain socket";
+    homepage    = "https://github.com/msabramo/requests-unixsocket";
+    license     = licenses.asl20;
+    platforms   = platforms.linux;
+  };
+  propagatedBuildInputs = [ urllib3 pytest pytestpep8 waitress ] ++ (if isPy3k then [requests2] else [requests]);
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cc49d53c704..133c10881eed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31763,6 +31763,8 @@ EOF
     };
   };
 
+  requests-unixsocket = callPackage ../development/python-modules/requests-unixsocket { };
+
 });
 
 in fix' (extends overrides packages)
