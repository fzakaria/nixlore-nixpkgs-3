From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/64] google-fonts: init at 2015-11-18
Date: Fri, 13 Nov 2015 03:11:29 +0000
Message-ID: <11001.patch.08c6a2cd92cc@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001/commits/08c6a2cd92ccd3bc1e5b7775d1488a54655d3d09
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                         |  5 +++++
 pkgs/data/fonts/google-fonts/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/google-fonts/default.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 107296089d0a..ebd7d56d7618 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -402,6 +402,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "TCL/TK License";
   };
 
+  ufl = {
+    fullName = "Ubuntu Font License 1.0";
+    url = http://font.ubuntu.com/ufl/ubuntu-font-licence-1.0.txt;
+  };
+
   unfree = {
     fullName = "Unfree";
     free = false;
diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
new file mode 100644
index 000000000000..9f14f945e353
--- /dev/null
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "google-fonts";
+  version = "2015-11-18";
+
+  src = fetchurl {
+    url = "https://github.com/google/fonts/archive/a26bc2b9f4ad27266c2587dc0355b3066519844a.tar.gz";
+    sha256 = "1aizwzsxg30mjds1628280bs7ishgsfairnx131654gm51aihw8p";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    find . -name "*.ttf" -exec cp -v {} $out/share/fonts/truetype \;
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.google.com/fontsl;
+    description = "Font files available from Google Font";
+    license = with licenses; [ asl20 ofl ufl ];
+    platforms = platforms.all;
+    maintainer = with maintainers; [ manveru ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf2f907ebca..4c36e78ebdb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1669,6 +1669,8 @@ let
 
   google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk { };
 
+  google-fonts = callPackage ../data/fonts/google-fonts { };
+
   gource = callPackage ../applications/version-management/gource { };
 
   gparted = callPackage ../tools/misc/gparted { };
