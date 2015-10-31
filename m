From: "Igor Sharonov" <igor.sharonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] pythonPackages.i3pystatus: init at 3.33
Date: Sat, 31 Oct 2015 14:19:54 +0000
Message-ID: <10749.patch.fa44834ff2bb@nixpkgs.nixlore.dev>
In-Reply-To: <10749@nixpkgs.nixlore.dev>
References: <10749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10749/commits/fa44834ff2bb62a388637b8331277b9e1c53736a
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d2b85b5ad67..e9460127c666 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4060,6 +4060,41 @@ let
     };
   };
 
+  i3pystatus = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    version = "3.33";
+    pname = "i3pystatus";
+    namePrefix = "";
+    disabled = !isPy3k;
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/i/${pname}/${name}.tar.gz";
+      sha256 = "1fs2nlzm9in8bwg8cm3567ayiha0v7k8pn793pm5fb7lywaalasy";
+    };
+
+    propagatedBuildInputs = with self; [ keyring colour netifaces praw psutil
+      basiciw pkgs.libpulseaudio ];
+    ldWrapperSuffix = "--suffix LD_LIBRARY_PATH : \"${pkgs.libpulseaudio}/lib\"";
+    makeWrapperArgs = [ ldWrapperSuffix ]; # libpulseaudio.so is loaded manually
+
+    postInstall = ''
+      makeWrapper ${python.interpreter} $out/bin/${pname}-python-interpreter \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        ${ldWrapperSuffix}
+    '';
+
+    meta = {
+      homepage = https://github.com/enkore/i3pystatus;
+      description = "A complete replacement for i3status";
+      longDescription = ''
+        i3pystatus is a growing collection of python scripts for status output compatible
+        to i3status / i3bar of the i3 window manager.
+      '';
+      license = licenses.mit;
+      platforms = platforms.linux;
+    };
+  };
+
   jdcal = buildPythonPackage rec {
     version = "1.0";
     name = "jdcal-${version}";
