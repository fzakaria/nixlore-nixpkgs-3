From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] horozon-eda-unstable: init at 2019-02-27
Date: Thu, 28 Feb 2019 00:14:55 +0000
Message-ID: <56497.patch.6b812dc86584@nixpkgs.nixlore.dev>
In-Reply-To: <56497@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497/commits/6b812dc8658446882ab3281d607cb5b2cf13d468
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/horizon-eda/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/horizon-eda/default.nix

diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
new file mode 100644
index 000000000000..f595be865b68
--- /dev/null
+++ b/pkgs/applications/science/electronics/horizon-eda/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, pkgconfig, sqlite, libyamlcpp, libuuid, gnome3, epoxy, librsvg, zeromq, cppzmq, glm, libgit2, curl, boost, python3, opencascade, wrapGAppsHook }:
+
+stdenv.mkDerivation rec {
+	name = "horizon-eda-${version}";
+	version = "20190227";
+
+	src = fetchFromGitHub {
+		owner = "carrotIndustries";
+		repo = "horizon";
+		rev = "810fc8d1f59096ba3e1aac9d4b2187b1010b202a";
+		sha256 = "0qxw3vsbf9cg6b3pp3z1k2fjl8xrnjdr2gcncnr5jzd1mix6yd4y";
+	};
+
+	# Version in specific format, created by: "git log -1 --pretty="format:%h %ci %s"
+	patchPhase = ''
+		mkdir .git && touch .git/HEAD && touch .git/index
+		echo "const char *gitversion = \"810fc8d 2019-02-27 00:05:27 +0100 fix some includes\";" > src/gitversion.cpp
+	'';
+
+	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 opencascade ];
+
+	nativeBuildInputs = [ wrapGAppsHook ];
+
+	NIX_CFLAGS_COMPILE = "-I${opencascade}/include/oce";
+
+	installPhase = ''
+		mkdir -p $out/bin
+		cp horizon-eda $out/bin/
+		cp horizon-imp $out/bin/
+	'';
+
+	preFixup = ''
+		wrapProgram "$out/bin/horizon-eda" "''${gappsWrapperArgs[@]}"
+	'';
+
+	enableParallelBuilding = true;
+
+	meta = with stdenv.lib; {
+		description = "A free EDA software to develop printed circuit boards";
+		homepage = https://github.com/carrotIndustries/horizon;
+		maintainers = with maintainers; [ luz ];
+		license = licenses.gpl3;
+		platforms = platforms.linux;
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b231ba0c9fa..1d786bf5513d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21989,6 +21989,8 @@ in
 
   gtkwave = callPackage ../applications/science/electronics/gtkwave { };
 
+  horizon-eda = callPackage ../applications/science/electronics/horizon-eda { };
+
   kicad = callPackage ../applications/science/electronics/kicad {
     wxGTK = wxGTK30;
     boost = boost160;
