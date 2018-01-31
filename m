From: "Andrew Scott" <3648487+ayyjayess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sacad: init at 2.0.6 web_cache: init at 1.0.2
Date: Wed, 31 Jan 2018 15:04:13 +0000
Message-ID: <34458.patch.aacef74ed440@nixpkgs.nixlore.dev>
In-Reply-To: <34458@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458/commits/aacef74ed4408f8713e3c9e7c10a08bee943e86f
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/web_cache/default.nix      | 22 +++++++++++
 pkgs/tools/misc/sacad/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/web_cache/default.nix
 create mode 100644 pkgs/tools/misc/sacad/default.nix

diff --git a/pkgs/development/python-modules/web_cache/default.nix b/pkgs/development/python-modules/web_cache/default.nix
new file mode 100644
index 000000000000..1d01cb9966b0
--- /dev/null
+++ b/pkgs/development/python-modules/web_cache/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchPypi, buildPythonPackage, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "web_cache";
+  version = "1.0.2";
+  name = "${pname}-${version}";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "05mmxf5f312mi9g417zad20f8v76wjm36b0v75x96diffccaafp0";
+  };
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Simple Python key-value storage backed up by sqlite3 database";
+    homepage = https://github.com/desbma/web_cache;
+    license = licenses.lgpl21;
+  };
+}
diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
new file mode 100644
index 000000000000..4ba46300f578
--- /dev/null
+++ b/pkgs/tools/misc/sacad/default.nix
@@ -0,0 +1,37 @@
+{ pkgs, jpegoptim, optipng }:
+
+let
+  inherit (pkgs.python3.pkgs) buildPythonApplication fetchPypi;
+in
+buildPythonApplication rec {
+  pname = "sacad";
+  version = "2.0.6";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1vb2y18lmsm742pwff9164plbji3vjmx06accc84vws1nv7d1rzg";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = with pkgs.python3.pkgs; [
+    aiohttp
+    appdirs
+    cssselect
+    lxml
+    mutagen
+    pillow
+    tqdm
+    web_cache
+    jpegoptim
+    optipng
+  ];
+
+  meta = {
+    description = "Smart Automatic Cover Art Downloader";
+    license = pkgs.stdenv.lib.licenses.mpl20;
+    homepage = https://github.com/desbma/sacad;
+    maintainers = with pkgs.stdenv.lib.maintainers; [ ayyjayess ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d89ab305966f..bdeebe125c5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4502,6 +4502,8 @@ with pkgs;
 
   sablotron = callPackage ../tools/text/xml/sablotron { };
 
+  sacad = callPackage ../tools/misc/sacad { };
+
   safecopy = callPackage ../tools/system/safecopy { };
 
   safe-rm = callPackage ../tools/system/safe-rm { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1820125b0a58..5cc4ffcdadf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18313,6 +18313,8 @@ EOF
 
   waitress-django = callPackage ../development/python-modules/waitress-django { };
 
+  web_cache = callPackage ../development/python-modules/web_cache { };
+
   webassets = buildPythonPackage rec {
     name = "webassets-${version}";
     version = "0.12.1";
