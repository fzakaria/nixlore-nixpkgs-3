From: "Danny Wilson" <danny@onlinetouch.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add storm package.
Date: Mon, 02 Sep 2013 11:54:29 +0000
Message-ID: <901.patch.04a232f28b1f@nixpkgs.nixlore.dev>
In-Reply-To: <901@nixpkgs.nixlore.dev>
References: <901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/901/commits/04a232f28b1f22b01da157f8d09e2f56fafa1cbc
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/computing/storm/default.nix | 35 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/computing/storm/default.nix

diff --git a/pkgs/servers/computing/storm/default.nix b/pkgs/servers/computing/storm/default.nix
new file mode 100644
index 000000000000..083ad5e64391
--- /dev/null
+++ b/pkgs/servers/computing/storm/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, unzip, jzmq, jdk, lib, python}:
+
+stdenv.mkDerivation {
+  name = "storm-0.8.2";
+  src = fetchurl {
+    url = https://dl.dropbox.com/u/133901206/storm-0.8.2.zip;
+    sha256 = "8761aea0b54e5bab4a68b259bbe6b5b2f8226204488b5559eba57a0c458b2bbc";
+  };
+
+  buildInputs = [ unzip jzmq ];
+
+  installPhase = ''
+    # Remove junk
+    rm -f lib/jzmq*
+    mkdir -p /var/log/storm
+    mv bin/storm $out/bin/
+    rm -R bin
+
+    # Fix shebang header for python scripts
+    sed -i -e "s|#!/usr/bin/.*python|#!${python}/bin/python|" bin/storm;
+
+    mkdir -p $out
+    cp -av * $out
+    ln -s /var/log/storm $out/logs
+  '';
+
+  dontStrip = true;
+
+  meta = {
+    homepage = "http://storm-project.net";
+    description = "Storm, free and open source distributed realtime computation system.";
+    license = "Eclipse Public License 1.0";
+    maintainers = [ lib.maintainers.blue ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 884caf161d92..2710098375a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6170,6 +6170,8 @@ let
 
   thttpd = callPackage ../servers/http/thttpd { };
 
+  storm = callPackage ../servers/computing/storm { };
+
   tomcat5 = callPackage ../servers/http/tomcat/5.0.nix { };
 
   tomcat6 = callPackage ../servers/http/tomcat/6.0.nix { };
