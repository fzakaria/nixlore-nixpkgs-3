From: "Igor Sharonov" <igor.sharonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.basiciw: init at 0.2.2
Date: Wed, 21 Oct 2015 20:04:19 +0000
Message-ID: <10521.patch.6610f4b67916@nixpkgs.nixlore.dev>
In-Reply-To: <10521@nixpkgs.nixlore.dev>
References: <10521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10521/commits/6610f4b67916de4aa997c9a5b76ce8a724f256c1
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ea48f7f54ee..8d019d380e3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -910,6 +910,28 @@ let
     };
   };
 
+  basiciw = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    version = "0.2.2";
+    pname = "basiciw";
+    disabled = isPy26 || isPy27;
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/b/${pname}/${name}.tar.gz";
+      sha256 = "1ajmflvvlkflrcmqmkrx0zaira84z8kv4ssb2jprfwvjh8vfkysb";
+    };
+
+    buildInputs = [ pkgs.gcc ];
+    propagatedBuildInputs = [ pkgs.wirelesstools ];
+
+    meta = {
+      description = "Get info about wireless interfaces using libiw";
+      homepage = http://github.com/enkore/basiciw;
+      platforms = platforms.linux;
+      license = licenses.gpl2;
+    };
+  };
+
   batinfo = buildPythonPackage rec {
     version = "0.2";
     name = "batinfo-${version}";
