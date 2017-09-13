From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pomegranate: init at 0.7.7
Date: Wed, 13 Sep 2017 23:10:44 +0000
Message-ID: <29338.patch.9801abeac45d@nixpkgs.nixlore.dev>
In-Reply-To: <29338@nixpkgs.nixlore.dev>
References: <29338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29338/commits/9801abeac45d9f496e43b546932ee1e7c3ee2cce
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pomegranate/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pomegranate/default.nix

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
new file mode 100644
index 000000000000..ba9340863278
--- /dev/null
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, pythonPackages, fetchFromGitHub }:
+
+pythonPackages.buildPythonPackage rec {
+  pname = "pomegranate";
+  version = "0.7.7";
+  name  = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    repo = "pomegranate";
+    owner = "jmschrei";
+    rev = version;
+    sha256 = "07zkg9jxjql00ppmkc4wsm2xidx58xnkmbbqaqv8jmh67y80yx75";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ numpy scipy cython networkx joblib ];
+
+  buildInputs = [ pythonPackages.nose ];
+
+  meta = with stdenv.lib; {
+    description = "Probabilistic and graphical models for Python, implemented in cython for speed";
+    homepage = https://github.com/jmschrei/pomegranate;
+    license = licenses.mit;
+    maintainers = with maintainers; [ rybern ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9edf6571a527..e09152d95ac5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7285,6 +7285,8 @@ in {
 
   podcastparser = callPackage ../development/python-modules/podcastparser { };
 
+  pomegranate = callPackage ../development/python-modules/pomegranate { };
+
   poppler-qt4 = buildPythonPackage rec {
     name = "poppler-qt4-${version}";
     version = "0.18.1";
