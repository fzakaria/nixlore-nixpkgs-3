From: "Christopher Rosset" <chris@rosset.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ephem: init at 3.7.6.0
Date: Sat, 23 Sep 2017 17:26:51 +0000
Message-ID: <29710.patch.c54f0dbe02aa@nixpkgs.nixlore.dev>
In-Reply-To: <29710@nixpkgs.nixlore.dev>
References: <29710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29710/commits/c54f0dbe02aa895b0b6083aa0e7a6bfc21ba50bc
X-GitHub-Login: chrisrosset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compute positions of the planets and stars
---
 lib/maintainers.nix                           |  1 +
 .../python-modules/ephem/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ephem/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index aba9eb0e2bcf..ec0d49dd35da 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -107,6 +107,7 @@
   choochootrain = "Hurshal Patel <hurshal@imap.cc>";
   chris-martin = "Chris Martin <ch.martin@gmail.com>";
   chrisjefferson = "Christopher Jefferson <chris@bubblescope.net>";
+  chrisrosset = "Christopher Rosset <chris@rosset.org.uk>";
   christopherpoole = "Christopher Mark Poole <mail@christopherpoole.net>";
   ciil = "Simon Lackerbauer <simon@lackerbauer.com>";
   ckampka = "Christian Kampka <christian@kampka.net>";
diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
new file mode 100644
index 000000000000..30d356414b6d
--- /dev/null
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, python, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "ephem";
+  name = "${pname}-${version}";
+  version = "3.7.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7a4c82b1def2893e02aec0394f108d24adb17bd7b0ca6f4bc78eb7120c0212ac";
+  };
+
+  # Unfortunately, the tests are broken for Python 3 in 3.7.6.0. They have been
+  # fixed in https://github.com/brandon-rhodes/pyephem/commit/c8633854e2d251a198b0f701d0528b508baa2411
+  # but there has not been a new release since then.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Compute positions of the planets and stars";
+    homepage = https://pypi.python.org/pypi/ephem/;
+    license = licenses.lgpl3;
+    maintainers = with stdenv.lib.maintainers; [ chrisrosset ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e94da936af31..204b16b5879e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26694,6 +26694,7 @@ EOF
 
   parse-type = callPackage ../development/python-modules/parse-type { };
 
+  ephem = callPackage ../development/python-modules/ephem { };
 });
 
 in fix' (extends overrides packages)
