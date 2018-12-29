From: "Ben Justus Bals" <benbals@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u2f-udev-rules: init at 1.1.6
Date: Sat, 29 Dec 2018 13:28:11 +0000
Message-ID: <53036.patch.4d01cbea2d26@nixpkgs.nixlore.dev>
In-Reply-To: <53036@nixpkgs.nixlore.dev>
References: <53036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53036/commits/4d01cbea2d26f3a65c682b036aa02c26f8d4a7ed
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../tools/security/u2f-udev-rules/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/u2f-udev-rules/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48474b21235d..97debd368d78 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -510,6 +510,11 @@
     github = "bdimcheff";
     name = "Brandon Dimcheff";
   };
+  benbals = {
+    name = "Ben Justus Bals";
+    github = "BenBals";
+    email = "benbals@posteo.de";
+  };
   bendlas = {
     email = "herwig@bendlas.net";
     github = "bendlas";
diff --git a/pkgs/tools/security/u2f-udev-rules/default.nix b/pkgs/tools/security/u2f-udev-rules/default.nix
new file mode 100644
index 000000000000..cf622d7747f7
--- /dev/null
+++ b/pkgs/tools/security/u2f-udev-rules/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub }:
+
+## Usage
+# In NixOS, simply add this package to services.udev.packages:
+#   services.udev.packages = [ pkgs.u2f-udev-rules ];
+
+stdenv.mkDerivation rec {
+  name = "u2f-udev-rules-${version}";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "Yubico";
+    repo = "libu2f-host";
+    rev = "libu2f-host-" + version;
+    sha256 = "3735fe2e4c763fc998a6a7d8401b26ec0efbae0dfe943bdd521962d07d68c01a";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -D 70-u2f.rules $out/lib/udev/rules.d/70-u2f.rules
+  '';
+
+  meta = {
+    homepage = https://support.yubico.com/support/solutions/articles/15000006449-using-your-u2f-yubikey-with-linux;
+    description = "udev rules for your U2F key like a Yubikey";
+    longDescription = ''
+      These udev rules written by Yubico, the makers of the Yubikey add support for the
+      Yubikey, Happlink Security Key, HyperSecu HyperFIDO, Feitian ePass FIDO, JaCarta U2F,
+      U2F Zero, VASCO SecureClick, Bluink Key, Thetis Key, Nitrokey FIDO U2F and the Google Titan U2F.
+      Simply add this to your configuration: services.udev.packages = [ pkgs.u2f-udev-rules ];
+    '';
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ benbals ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0ccf05902d1..c5fb543c605b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5905,6 +5905,8 @@ in
 
   txtw = callPackage ../tools/misc/txtw { };
 
+  u2f-udev-rules = callPackage ../tools/security/u2f-udev-rules { };
+
   u9fs = callPackage ../servers/u9fs { };
 
   ua = callPackage ../tools/networking/ua { };
