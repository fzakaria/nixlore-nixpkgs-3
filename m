From: "Richard Ipsum" <richardipsum@fastmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmdtest: init at version 0.18
Date: Fri, 06 Nov 2015 10:29:49 +0000
Message-ID: <10843.patch.5c81662da6a8@nixpkgs.nixlore.dev>
In-Reply-To: <10843@nixpkgs.nixlore.dev>
References: <10843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10843/commits/5c81662da6a8290523ed1306a21ca687a3833737
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 356d3e28f1cd..5147af9eac9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19123,6 +19123,27 @@ let
     };
   };
 
+  cmdtest = buildPythonPackage rec {
+    name = "cmdtest-${version}";
+    version = "0.18";
+    disabled = isPy3k || isPyPy;
+
+    propagatedBuildInputs = with self; [ cliapp ttystatus markdown ];
+
+    # TODO: cmdtest tests must be run before the buildPhase
+    doCheck = false;
+
+    src = pkgs.fetchurl {
+      url = "http://code.liw.fi/debian/pool/main/c/cmdtest/cmdtest_0.18.orig.tar.xz";
+      sha256 = "068f24k8ad520hcf8g3gj7wvq1wspyd46ay0k9xa360jlb4dv2mn";
+    };
+
+    meta = {
+      homepage = http://liw.fi/cmdtest/;
+      description = "black box tests Unix command line tools";
+    };
+  };
+
   tornado = buildPythonPackage rec {
     name = "tornado-${version}";
     version = "4.2.1";
