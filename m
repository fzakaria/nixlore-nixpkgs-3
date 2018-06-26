From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipit-gtk3: init at 20180725
Date: Tue, 26 Jun 2018 02:04:21 +0000
Message-ID: <42598.patch.f9a2f894b624@nixpkgs.nixlore.dev>
In-Reply-To: <42598@nixpkgs.nixlore.dev>
References: <42598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42598/commits/f9a2f894b624294a1baa879ef446595f5e77108d
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/clipit-gtk3/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/clipit-gtk3/default.nix

diff --git a/pkgs/applications/misc/clipit-gtk3/default.nix b/pkgs/applications/misc/clipit-gtk3/default.nix
new file mode 100644
index 000000000000..1c663b00da72
--- /dev/null
+++ b/pkgs/applications/misc/clipit-gtk3/default.nix
@@ -0,0 +1,41 @@
+{ fetchFromGitHub
+, autoconf
+, automake
+, stdenv
+, intltool
+, pkgconfig
+, gtk3
+, xdotool
+, hicolor-icon-theme
+, libappindicator-gtk3
+}:
+
+stdenv.mkDerivation rec {
+  name = "clipit-${version}";
+  version = "50d983514386029a1f133187902084b753458f32";
+
+  src = fetchFromGitHub {
+    owner = "IvanMalison";
+    repo = "ClipIt";
+    rev = version;
+    sha256 = "1d52zjnxmcp2kr4wvq2yn9fhr61v9scp91fxfvasvz5m7k1zagdn";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+      autoconf automake intltool gtk3 xdotool hicolor-icon-theme
+      libappindicator-gtk3
+    ];
+
+  preConfigure = "./autogen.sh";
+  configureFlags = ["--with-gtk3" "--enable-appindicator"];
+  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  meta = with stdenv.lib; {
+    description = "Lightweight GTK+ Clipboard Manager";
+    homepage    = "http://clipit.rspwn.com";
+    maintainers = with stdenv.lib.maintainers; [ imalison ];
+    license     = licenses.gpl3;
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cae3fa291da..b606cb8bdfb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15324,6 +15324,8 @@ with pkgs;
 
   clipit = callPackage ../applications/misc/clipit { };
 
+  clipit-gtk3 = callPackage ../applications/misc/clipit-gtk3 { };
+
   cloud-print-connector = callPackage ../servers/cloud-print-connector { };
 
   clp = callPackage ../applications/science/math/clp { };
