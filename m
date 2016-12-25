From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.scruffington: init at 0.3.7
Date: Sun, 25 Dec 2016 00:54:23 +0000
Message-ID: <21398.patch.25589f3d4604@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/25589f3d460461ddb4ed2d4313706fcf79d4e442
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scruffington/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/scruffington/default.nix

diff --git a/pkgs/development/python-modules/scruffington/default.nix b/pkgs/development/python-modules/scruffington/default.nix
new file mode 100644
index 000000000000..47b29b338602
--- /dev/null
+++ b/pkgs/development/python-modules/scruffington/default.nix
@@ -0,0 +1,29 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage,
+pyyaml, six, nose
+}:
+
+buildPythonPackage rec {
+  pname = "scruffington";
+  name = "${pname}-${version}";
+  version = "0.3.7";
+  src = pkgs.fetchurl {
+    # github release not PyPI so we have tests
+    url = "https://github.com/snare/scruffy/archive/v${version}.tar.gz";
+    sha256 = "1585xpvdyz85nmxhdgfvb8hdv8jlbv2yx41lfxl3wlr8ck61yrs3";
+  };
+  # fails when run multiple times as different users
+  # https://github.com/snare/scruffy/issues/15
+  doCheck = false;
+  checkPhase = ''
+    nosetests
+  '';
+  meta = with stdenv.lib; {
+    description = "Scruffy. The janitor";
+    homepage    = "https://github.com/snare/scruffy";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+  };
+  propagatedBuildInputs = [ pyyaml six nose ];
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afa384342e93..7c7af8ed1a74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31773,6 +31773,8 @@ EOF
 
   aniso8601 = callPackage ../development/python-modules/aniso8601 { };
 
+  scruffington = callPackage ../development/python-modules/scruffington { };
+
 });
 
 in fix' (extends overrides packages)
