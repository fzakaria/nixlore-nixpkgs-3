From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.mal: init at 2018-03-01
Date: Sat, 10 Mar 2018 16:59:38 +0000
Message-ID: <36762.patch.5a144afafb77@nixpkgs.nixlore.dev>
In-Reply-To: <36762@nixpkgs.nixlore.dev>
References: <36762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36762/commits/5a144afafb77bea44ce03d8e28f02f8c1488411d
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mal/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/mal/default.nix

diff --git a/pkgs/development/python-modules/mal/default.nix b/pkgs/development/python-modules/mal/default.nix
new file mode 100644
index 000000000000..e41160ce9fce
--- /dev/null
+++ b/pkgs/development/python-modules/mal/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub,
+  buildPythonPackage, isPy34, isPy35,
+  appdirs, requests, decorating
+}:
+
+buildPythonPackage rec {
+  pname = "mal";
+  version = "2018-03-01";
+
+  # we have to use the git version because the latest version on PyPI, 0.3.2,
+  # requires `decorating == 0.5.2` which fails to build
+  src = fetchFromGitHub {
+    owner  = "ryukinix";
+    repo   = "mal";
+    rev    = "4930bc69ed471691df90e9da8ccd41409f21f989";
+    sha256 = "00l1vljzvhv4a42mljvl02dkn2jgjd19845c973hxc5m8p5c06xc";
+  };
+
+  propagatedBuildInputs = [ appdirs requests decorating ];
+
+  # tests currently fail on Python 3.6, try adding isPy36 when the next version
+  # after 0.3.2 is released
+  disabled = !(isPy34 || isPy35);
+
+  meta = with stdenv.lib; {
+    description = "Command-line interface to the MyAnimeList API";
+    homepage    = "https://github.com/ryukinix/mal";
+    maintainers = [ maintainers.taktoa ];
+    license     = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3311506f3d05..58458666f7e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5424,6 +5424,8 @@ in {
     };
   };
 
+  mal = callPackage ../development/python-modules/mal { };
+
   python-mapnik = buildPythonPackage rec {
     name = "python-mapnik-${version}";
     version = "3.0.13";
