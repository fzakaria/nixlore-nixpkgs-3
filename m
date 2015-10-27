From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googleplaydownloader: init at 1.8
Date: Tue, 27 Oct 2015 05:49:12 +0000
Message-ID: <10636.patch.f9b16a65cf5b@nixpkgs.nixlore.dev>
In-Reply-To: <10636@nixpkgs.nixlore.dev>
References: <10636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10636/commits/f9b16a65cf5b57512a0dddd5baf7314b11f05357
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a6b2ac21545..2ba1b7ac573b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3811,6 +3811,37 @@ let
     propagatedBuildInputs = with self; [ gdata ];
   };
 
+  googleplaydownloader = buildPythonPackage rec {
+    version = "1.8";
+    name = "googleplaydownloader-${version}";
+
+    src = pkgs.fetchurl {
+       url = "https://codingteam.net/project/googleplaydownloader/download/file/googleplaydownloader_${version}.orig.tar.gz";
+       sha256 = "1hxl4wdbiyq8ay6vnf3m7789jg0kc63kycjj01x1wm4gcm4qvbkx";
+     };
+
+    disabled = ! isPy27;
+
+    propagatedBuildInputs = with self; [ configparser pyasn1 ndg-httpsclient requests protobuf wxPython];
+
+    preBuild = ''
+      substituteInPlace googleplaydownloader/__init__.py --replace \
+        'open(os.path.join(HERE, "googleplaydownloader"' \
+        'open(os.path.join(HERE'
+    '';
+
+    postInstall = ''
+      cp -R googleplaydownloader/ext_libs $out/${python.sitePackages}/
+    '';
+
+    meta = {
+      homepage = https://codingteam.net/project/googleplaydownloader;
+      description = "Graphical software to download APKs from the Google Play store";
+      license = licenses.agpl3;
+      maintainers = with maintainers; [ DamienCassou ];
+    };
+  };
+
   gplaycli = buildPythonPackage rec {
     version = "0.1.2";
     name = "gplaycli-${version}";
