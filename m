From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] pycryptodome: init at 3.4
Date: Fri, 11 Mar 2016 12:07:27 +0000
Message-ID: <13835.patch.9fa0b3850015@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/9fa0b38500156ff50ecbf737ba2fd7eab25643ae
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c788f428d350..4156e9bd5c9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16294,6 +16294,19 @@ in modules // {
   };
 
 
+  pycryptodome = buildPythonPackage rec {
+    name = "pycryptodome-3.4";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pycryptodome/${name}.tar.gz";
+      sha256 = "0nc4ry2ah56l40hr1dilw19ksma8bx3cmn99mp5vml4jlz9zkg16";
+    };
+    meta = {
+      homepage = http://www.pycryptodome.org;
+      description = "Self-contained Python package of low-level cryptographic primitives";
+      license = licenses.bsd2;
+    };
+  };
+
   pycryptopp = buildPythonPackage (rec {
     name = "pycryptopp-0.6.0.1206569328141510525648634803928199668821045408958";
     disabled = isPy3k || isPyPy;  # see https://bitbucket.org/pypy/pypy/issue/1190/
