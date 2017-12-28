From: "oida" <oida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 17:38:46 +0000
Message-ID: <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
In-Reply-To: <33141@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141/commits/7bb6261129c649e50ea0e7e92ac4fcd6c857f418
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/anarchism/default.nix | 42 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 +++-
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/misc/anarchism/default.nix

diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
new file mode 100644
index 000000000000..008cd209d4a8
--- /dev/null
+++ b/pkgs/misc/anarchism/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "anarchism-${version}";
+  version = "15.0";
+  src = fetchurl {
+    url = https://0xacab.org/ju/afaq/repository/master/archive.tar.gz;
+    sha256 = "b081885152628c67c0f6d9101be17095d84684bc9dd2c7d4e50f5744614883ef";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/doc/anarchism/html
+    mkdir $out/share/doc/anarchism/markdown
+    mkdir -p $out/share/applications/
+    cp -r html $out/share/doc/anarchism/
+    cp -r markdown $out/share/doc/anarchism/
+    echo \[Desktop Entry\] > $out/share/applications/anarchism.desktop
+    echo 'Encoding=UTF-8' >> $out/share/applications/anarchism.desktop
+    echo 'Name=An Anarchist FAQ' >> $out/share/applications/anarchism.desktop
+    echo 'GenericName=Anarchism' >> $out/share/applications/anarchism.desktop
+    echo 'Comment=Exhaustive exploration of Anarchist theory and practice' >> $out/share/applications/anarchism.desktop
+    echo Exec=xdg-open file:///$out/share/doc/anarchism/html/index.html >> $out/share/applications/anarchism.desktop
+    echo 'Terminal=false' >> $out/share/applications/anarchism.desktop
+    echo 'Type=Application' >> $out/share/applications/anarchism.desktop
+    echo 'Categories=Education;' >> $out/share/applications/anarchism.desktop
+    echo 'StartupNotify=true' >> $out/share/applications/anarchism.desktop
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Exhaustive exploration of Anarchist theory and practice.";
+    longDescription = ''
+      The Anarchist FAQ is an excellent source of information regarding
+      Anarchist (libertarian socialist) theory and practice. It covers all major
+      topics, from the basics of Anarchism to very specific discussions of
+      politics, social organization, and economics.
+    '';
+    homepage = http://www.anarchistfaq.org;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ maintainers.oida ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 912714a45509..a9885332bcf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1216,7 +1216,7 @@ with pkgs;
   mpdris2 = callPackage ../tools/audio/mpdris2 { };
 
   nfdump = callPackage ../tools/networking/nfdump { };
-  
+
   nrsc5 = callPackage ../applications/misc/nrsc5 { };
 
   onboard = callPackage ../applications/misc/onboard { };
@@ -19254,6 +19254,8 @@ with pkgs;
 
   ### MISC
 
+  anarchism = callPackage ../misc/anarchism { };
+
   antimicro = libsForQt5.callPackage ../tools/misc/antimicro { };
 
   atari800 = callPackage ../misc/emulators/atari800 { };
