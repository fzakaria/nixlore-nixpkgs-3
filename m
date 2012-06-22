From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Added ubuntu-font-family
Date: Fri, 22 Jun 2012 22:57:36 +0000
Message-ID: <19.patch.1b2d1f839992@nixpkgs.nixlore.dev>
In-Reply-To: <19@nixpkgs.nixlore.dev>
References: <19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19/commits/1b2d1f839992f7f93346bdc20fd2fb9bea9f92e2
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/fonts/ubuntu-font-family/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/data/fonts/ubuntu-font-family/default.nix

diff --git a/pkgs/data/fonts/ubuntu-font-family/default.nix b/pkgs/data/fonts/ubuntu-font-family/default.nix
new file mode 100644
index 000000000000..ad798b84eb9c
--- /dev/null
+++ b/pkgs/data/fonts/ubuntu-font-family/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "ubuntu-font-family-0.80";
+  buildInputs = [unzip];
+
+  src = fetchurl {
+    url = http://font.ubuntu.com/download/ubuntu-font-family-0.80.zip;
+    sha256 = "107170099bbc3beae8602b97a5c423525d363106c3c24f787d43e09811298e4c";
+  };
+
+  installPhase =
+    ''
+      mkdir -p $out/share/fonts/ubuntu
+      cp *.ttf $out/share/fonts/ubuntu
+    '';
+
+  meta = {
+    description = "The Ubuntu typeface has been specially created to complement the Ubuntu tone of voice. It has a contemporary style and contains characteristics unique to the Ubuntu brand that convey a precise, reliable and free attitude.";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bfe8f2b3a32..5cddfc5fcb1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6213,6 +6213,8 @@ let
 
   vistafonts = callPackage ../data/fonts/vista-fonts { };
 
+  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
+
   wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
 
   xhtml1 = callPackage ../data/sgml+xml/schemas/xml-dtd/xhtml1 { };
