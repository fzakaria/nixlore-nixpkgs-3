From: "Unai Zalakain" <unai@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pysrt: init at 1.1.1
Date: Thu, 18 May 2017 09:17:59 +0000
Message-ID: <25884.patch.610c27ca64ec@nixpkgs.nixlore.dev>
In-Reply-To: <25884@nixpkgs.nixlore.dev>
References: <25884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25884/commits/610c27ca64ec28e4a1851406c45f75cea78d4422
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysrt/default.nix          | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysrt/default.nix

diff --git a/pkgs/development/python-modules/pysrt/default.nix b/pkgs/development/python-modules/pysrt/default.nix
new file mode 100644
index 000000000000..49b93eabde78
--- /dev/null
+++ b/pkgs/development/python-modules/pysrt/default.nix
@@ -0,0 +1,23 @@
+{ stdenv
+, buildPythonApplication
+, fetchurl
+, chardet
+}:
+
+buildPythonApplication rec {
+  name = "pysrt-${version}";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "mirror://pypi/p/pysrt/${name}.tar.gz";
+    sha256 = "1anhfilhamdv15w9mmzwc5a8fsri00ghkmcws4r5mz298m110k7v";
+  };
+
+  propagatedBuildInputs = [ chardet ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/byroot/pysrt;
+    license = licenses.gpl3;
+    description = "Python library used to edit or create SubRip files";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1516ccaa94f5..9ecfd9492566 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9148,6 +9148,8 @@ in {
     };
   };
 
+  pysrt = callPackage ../development/python-modules/pysrt { };
+
   pytools = buildPythonPackage rec {
     name = "pytools-${version}";
     version = "2016.2.1";
