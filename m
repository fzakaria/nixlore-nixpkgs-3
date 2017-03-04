From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ocsigen_i18n: init at 3.1
Date: Sat, 04 Mar 2017 14:42:22 +0000
Message-ID: <23487.patch.ebf36208b5a3@nixpkgs.nixlore.dev>
In-Reply-To: <23487@nixpkgs.nixlore.dev>
References: <23487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23487/commits/ebf36208b5a3ed9502ffc108c7b5cf53177ad961
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocsigen-i18n/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/ocsigen-i18n/default.nix

diff --git a/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix b/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix
new file mode 100644
index 000000000000..16cf0757fa9b
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocsigen-i18n/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, buildOcaml }:
+
+buildOcaml rec
+{
+  name = "ocsigen-i18n";
+  version = "3.1.0";
+
+  minimumSupportedOcamlVersion = "4.03";
+
+  buildInputs = [ ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    make bindir=$out/bin install
+    '';
+
+  src = fetchurl {
+    url = "https://github.com/besport/${name}/archive/${version}.tar.gz";
+    sha256 = "0cw0mmr67wx03j4279z7ldxwb01smkqz9rbklx5lafrj5sf99178";
+  };
+
+  meta = {
+    homepage = https://github.com/besport/ocsigen-i18n;
+    description = "I18n made easy for web sites written with eliom";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = [ stdenv.lib.maintainers.gal_bolle ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09c8ec89961f..bf415b6b12a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5462,6 +5462,8 @@ with pkgs;
 
   ocaml-top = callPackage ../development/tools/ocaml/ocaml-top { };
 
+  ocsigen-i18n = ocamlPackages_4_03.callPackage ../development/tools/ocaml/ocsigen-i18n { };
+
   opa = callPackage ../development/compilers/opa {
     nodejs = nodejs-4_x;
     ocamlPackages = ocamlPackages_4_02;
