From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Flexibee accounting system, initial commit
Date: Mon, 25 Feb 2019 10:28:54 +0000
Message-ID: <56336.patch.d8ae7e6e2b90@nixpkgs.nixlore.dev>
In-Reply-To: <56336@nixpkgs.nixlore.dev>
References: <56336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56336/commits/d8ae7e6e2b90c0523075d1ea403b2ff6fd1f62dc
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/flexibee/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/office/flexibee/default.nix

diff --git a/pkgs/applications/office/flexibee/default.nix b/pkgs/applications/office/flexibee/default.nix
new file mode 100644
index 000000000000..96f7c3d468bb
--- /dev/null
+++ b/pkgs/applications/office/flexibee/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, jre, makeWrapper }:
+
+let basever = "2019.1";
+    version = "${basever}.0.1";in
+
+stdenv.mkDerivation {
+  name = "flexibee-${version}";
+
+  src = fetchurl {
+    url = "http://download.flexibee.eu/download/${basever}/${version}/flexibee-${version}.tar.gz";
+    sha256 = "9e73b8c670c8e3f9548a7fe7fc7fbb9f4a0205c59564d4de01fd4bf18ef4ed38";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir $out
+    mkdir $out/bin
+
+    cp -R * $out/
+
+    # Remove unused files
+    rm  $out/usr/bin/winstrom
+    rm -R $out/usr/sbin
+    rm -R $out/etc
+
+    makeWrapper $out/usr/bin/flexibee $out/bin/flexibee --set JAVA_HOME ${jre} --set FLEXIBEE_DIR "$out/usr/share/flexibee"
+  '';
+
+  meta = {
+    description = "Accounting economic system for person and business.";
+    homepage = https://flexibee.eu;
+    maintainers = [ stdenv.lib.maintainers.petrkr ];
+    license = stdenv.lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e209991730bf..df84882d6691 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2718,6 +2718,8 @@ in
 
   flent = python3Packages.callPackage ../applications/networking/flent { };
 
+  flexibee = callPackage ../applications/office/flexibee { };
+
   flpsed = callPackage ../applications/editors/flpsed { };
 
   fluentd = callPackage ../tools/misc/fluentd { };
