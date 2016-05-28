From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] fava: init at 0.3.0
Date: Sat, 28 May 2016 16:36:29 +0000
Message-ID: <15785.patch.5995d88721c1@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/5995d88721c15c0d6edc4c6fefcb0cfeb125d776
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 73 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/office/fava/default.nix

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
new file mode 100644
index 000000000000..067c48de282c
--- /dev/null
+++ b/pkgs/applications/office/fava/default.nix
@@ -0,0 +1,73 @@
+{ stdenv, pkgs, fetchurl, python3Packages }:
+
+let
+
+  # We're building beancount here as dependency-only package because fava 0.3.0
+  # depends on beancount-2.0b2, but beancount as in pkgs.beancount is from the
+  # master branch of the beancount repository (as the maintainer does not
+  # release versions).
+  beancount = python3Packages.buildPythonPackage rec {
+    version = "2.0b11";
+    name = "beancount-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/b/beancount/${name}.tar.gz";
+      sha256 = "0x7mflb6s1s0jd3pbcyf9rk19fj78spwpyb8ha7nslklfizml7qh";
+    };
+
+    buildInputs = with python3Packages; [ nose ];
+
+    # Automatic tests cannot be run because it needs to import some local modules for tests.
+    doCheck = false;
+    checkPhase = ''
+      nosetests
+    '';
+
+    propagatedBuildInputs = with python3Packages; [
+      beautifulsoup4
+      bottle
+      chardet
+      dateutil
+      google_api_python_client
+      lxml
+      ply
+      python_magic
+    ];
+
+    meta = {
+      homepage = http://furius.ca/beancount/;
+      description = "Double-entry bookkeeping computer language";
+      longDescription = ''
+          A double-entry bookkeeping computer language that lets you define
+          financial transaction records in a text file, read them in memory,
+          generate a variety of reports from them, and provides a web interface.
+      '';
+      license = stdenv.lib.licenses.gpl2;
+      maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+    };
+  };
+
+in
+python3Packages.buildPythonApplication rec {
+  version = "0.3.0";
+  name = "fava-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/aumayr/fava/releases/download/v${version}/beancount-fava-${version}.tar.gz";
+    sha256 = "1a5ws0amy2wf9vh4rxk9vn8822zfyizfprhrlnndwfps6mxd63np";
+  };
+
+  propagatedBuildInputs = with python3Packages;
+    [ flask dateutil pygments livereload wheel markdown2 flaskbabel tornado
+      click
+      beancount-pygments-lexer ] ++
+    [ beancount ];
+
+  meta = {
+    homepage = https://github.com/aumayr/fava;
+    description = "Web interface for beancount";
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c228aa0a68ca..40b122bb9e38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15452,6 +15452,8 @@ in
 
   fairymax = callPackage ../games/fairymax {};
 
+  fava = callPackage ../applications/office/fava {};
+
   fish-fillets-ng = callPackage ../games/fish-fillets-ng {};
 
   flightgear = qt5.callPackage ../games/flightgear { };
