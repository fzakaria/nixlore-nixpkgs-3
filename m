From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] new location
Date: Tue, 29 Mar 2016 03:25:34 +0000
Message-ID: <14283.patch.015c1f4d595b@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283/commits/015c1f4d595b2a66cd58616a97682ab0e99842a2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/shinken/default.nix | 34 +++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/monitoring/shinken/default.nix

diff --git a/pkgs/servers/monitoring/shinken/default.nix b/pkgs/servers/monitoring/shinken/default.nix
new file mode 100644
index 000000000000..10db60d81772
--- /dev/null
+++ b/pkgs/servers/monitoring/shinken/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl }:    
+
+{
+  shinken = buildPythonPackage rec {
+    version = "2.4.3";
+    name = "Shinken-${version}";
+    disabled = isPy3k; # Python 3 is not supported
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/S/Shinken/${name}.tar.gz";
+      sha256 = "1hxbnxlk2bacb7p6lim9kqy50581m0d3p3y6b9hw0x800lfk0y6q";
+    };
+
+    dontStrip = true; # no binaries to strip, so the build process generates lots of warnings
+
+    # missing: logging tagging
+
+    propagatedBuildInputs = with self; [
+      arrow bottle cffi cherrypy django paramiko pycurl pymongo pyopenssl
+    ];
+
+    checkPhase = ''
+      cd $out/test
+      ./quick_test.sh
+    '';
+
+    meta = {
+      homepage = http://www.shinken-monitoring.org/;
+      description = "A monitoring framework compatible with Nagios configuration and plugins";
+      license = licenses.agpl3;
+      maintainers = with maintainers; [ peterhoeg ];
+    };
+  };
+}
