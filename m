From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3.pkgs.xmlsec: init at 1.3.6
Date: Sat, 20 Oct 2018 00:10:51 +0000
Message-ID: <48726.patch.8574da69b2eb@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/8574da69b2eb786b6172ddcfa3073438f43ca3f2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlsec/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/xmlsec/default.nix

diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
new file mode 100644
index 000000000000..b8c35cd93e32
--- /dev/null
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchFromGitHub, buildPythonPackage, pkgconfig, lxml, xmlsec, libtool, libxml2, libxslt }:
+
+buildPythonPackage rec {
+  pname = "xmlsec";
+  version = "1.3.6";
+
+  # 1.3.6 not available on PyPI (https://github.com/mehcode/python-xmlsec/issues/89)
+  src = fetchFromGitHub {
+    owner = "mehcode";
+    repo = "python-xmlsec";
+    rev = version;
+    sha256 = "02jw5li5mk2ch3y6xvnd4w0r4gjrkws6k8ah461ijcv8pc2hxg0q";
+  };
+
+  buildInputs = [ libtool libxml2 libxslt ];
+
+  # TODO: is it possible to only depend on pkgconfig at build time?
+  propagatedBuildInputs = [ pkgconfig lxml xmlsec ];
+
+  # “import xmlsec” in tests requires libxmlsec1-openssl to be available
+  # TODO: how do we propagate this, so that other packages importing xmlsec
+  # do not crash with “SystemError: null argument to internal routine”
+  LD_LIBRARY_PATH = lib.makeLibraryPath [ xmlsec ];
+  
+  # TODO: fix tests
+  # https://github.com/mehcode/python-xmlsec/issues/84
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python bindings for the XML Security Library";
+    homepage = https://github.com/mehcode/python-xmlsec;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b58fa7d2eb2d..7626e47d629a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4196,6 +4196,10 @@ in {
 
   xml2rfc = callPackage ../development/python-modules/xml2rfc { };
 
+  xmlsec = callPackage ../development/python-modules/xmlsec {
+    inherit (pkgs) libtool libxml2 libxslt xmlsec;
+  };
+
   xmltodict = callPackage ../development/python-modules/xmltodict { };
 
   xarray = callPackage ../development/python-modules/xarray { };
