From: "Myrl Hex" <myrl.0xf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profont: init
Date: Wed, 13 Apr 2016 16:53:02 +0000
Message-ID: <14663.patch.974b083f2b23@nixpkgs.nixlore.dev>
In-Reply-To: <14663@nixpkgs.nixlore.dev>
References: <14663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14663/commits/974b083f2b23d25f30873209e5a06627facd3cfb
X-GitHub-Login: Myrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     |  1 +
 pkgs/data/fonts/profont/default.nix     | 32 +++++++++++++++++++++++++
 pkgs/data/fonts/proggyfonts/default.nix |  1 +
 pkgs/top-level/all-packages.nix         |  2 ++
 4 files changed, 36 insertions(+)
 create mode 100644 pkgs/data/fonts/profont/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0d4f441b96e5..2aa7b75689dc 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -242,6 +242,7 @@
   mtreskin = "Max Treskin <zerthurd@gmail.com>";
   mudri = "James Wood <lamudri@gmail.com>";
   muflax = "Stefan Dorn <mail@muflax.com>";
+  myrl = "Myrl Hex <myrl.0xf@gmail.com>";
   nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   nckx = "Tobias Geerinckx-Rice <tobias.geerinckx.rice@gmail.com>";
   nequissimus = "Tim Steinbach <tim@nequissimus.com>";
diff --git a/pkgs/data/fonts/profont/default.nix b/pkgs/data/fonts/profont/default.nix
new file mode 100644
index 000000000000..98227605ac84
--- /dev/null
+++ b/pkgs/data/fonts/profont/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "profont";
+
+  src = fetchurl {
+    url = "http://tobiasjung.name/downloadfile.php?file=profont-x11.zip";
+    sha256 = "19ww5iayxzxxgixa9hgb842xd970mwghxfz2vsicp8wfwjh6pawr";
+  };
+
+  buildInputs = [ unzip ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+  installPhase =
+    ''
+      mkdir -p $out/share/doc/$name $out/share/fonts/misc
+
+      cp LICENSE $out/share/doc/$name/LICENSE
+
+      for f in *.pcf; do
+        gzip -c "$f" > $out/share/fonts/misc/"$f".gz
+      done
+    '';
+
+  meta = with stdenv.lib; {
+    homepage = http://tobiasjung.name;
+    description = "A monospaced font created to be a most readable font for programming";
+    maintainers = with stdenv.lib.maintainers; [ myrl ];
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
index 1c41a92bf96c..9a4cfb3093bc 100644
--- a/pkgs/data/fonts/proggyfonts/default.nix
+++ b/pkgs/data/fonts/proggyfonts/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation rec {
     description = "A set of fixed-width screen fonts that are designed for code listings";
     license = licenses.mit;
     platforms = platforms.all;
+    maintainers = [ maintainers.myrl ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d98ab11da19..a72189033e3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11406,6 +11406,8 @@ in
 
   powerline-fonts = callPackage ../data/fonts/powerline-fonts { };
 
+  profont = callPackage ../data/fonts/profont { };
+
   proggyfonts = callPackage ../data/fonts/proggyfonts { };
 
   sampradaya = callPackage ../data/fonts/sampradaya { };
