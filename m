From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chili-sddm-theme: init at 0.1.5
Date: Fri, 05 Apr 2019 14:53:58 +0000
Message-ID: <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
In-Reply-To: <59016@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016/commits/77698567dbc60e8861fc74a7180caa1e6558c24b
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/chili/chili.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/themes/chili/chili.nix

diff --git a/pkgs/data/themes/chili/chili.nix b/pkgs/data/themes/chili/chili.nix
new file mode 100644
index 000000000000..a53eb363f348
--- /dev/null
+++ b/pkgs/data/themes/chili/chili.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, qtbase, qtquickcontrols, qtgraphicaleffects }:
+
+stdenv.mkDerivation rec {
+  pname = "chili";
+  version = "0.1.5";
+  
+  src = fetchFromGitHub {
+    owner = "MarianArlt";
+    repo = "sddm-chili";
+    rev = version;
+    sha256 = "036fxsa7m8ymmp3p40z671z163y6fcsa9a641lrxdrw225ssq5f3";
+  };
+
+  buildInputs = [ qtbase qtquickcontrols qtgraphicaleffects ];
+
+  installPhase = ''
+    mkdir -p $out/share/sddm/themes/chili
+    mv * $out/share/sddm/themes/chili/
+  '';
+
+  meta = with stdenv.lib; {
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mschneider ];
+    homepage = https://github.com/MarianArlt/sddm-chili;
+    description = "The chili login theme for SDDM";
+    longDescription = ''
+      Chili is hot, just like a real chili! Spice up the login experience for your users, your family and yourself. Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec4c15f6069f..e976b2180218 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17207,6 +17207,8 @@ in
 
   camingo-code = callPackage ../data/fonts/camingo-code { };
 
+  chili-theme = libsForQt5.callPackage ../data/themes/chili/chili.nix {};
+
   combinatorial_designs = callPackage ../data/misc/combinatorial_designs { };
 
   conway_polynomials = callPackage ../data/misc/conway_polynomials { };
