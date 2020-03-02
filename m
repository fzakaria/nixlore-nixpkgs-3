From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.switcher: init at 26
Date: Mon, 02 Mar 2020 13:18:46 +0000
Message-ID: <81522.patch.824ebe0fb8b6@nixpkgs.nixlore.dev>
In-Reply-To: <81522@nixpkgs.nixlore.dev>
References: <81522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81522/commits/824ebe0fb8b67da10ac4d2cced73b6c79c26ac9d
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/switcher/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/switcher/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
new file mode 100644
index 000000000000..85e0004d5976
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-switcher";
+  version = "26";
+
+  src = fetchFromGitHub {
+    owner = "daniellandau";
+    repo = "switcher";
+    rev = "b707bdfcfaac9bf6e73e162ab75b871eb920ae41";
+    sha256 = "1hx078w8mzaflwk8kd7s8np4041mbgca86rg7iyb9g8wbrbb0nzv";
+  };
+
+  uuid = "switcher@landau.fi";
+
+  nativeBuildInputs = [ glib ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/gnome-shell/extensions/${uuid}
+    cp -r * $out/share/gnome-shell/extensions/${uuid}/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Gnome Shell extension for switching windows by typing";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ danieldk ];
+    homepage = "https://github.com/daniellandau/switcher";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 404953a78294..ad217c5bdcbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23813,6 +23813,7 @@ in
     pidgin-im-integration = callPackage ../desktops/gnome-3/extensions/pidgin-im-integration { };
     remove-dropdown-arrows = callPackage ../desktops/gnome-3/extensions/remove-dropdown-arrows { };
     sound-output-device-chooser = callPackage ../desktops/gnome-3/extensions/sound-output-device-chooser { };
+    switcher = callPackage ../desktops/gnome-3/extensions/switcher { };
     system-monitor = callPackage ../desktops/gnome-3/extensions/system-monitor { };
     taskwhisperer = callPackage ../desktops/gnome-3/extensions/taskwhisperer { };
     tilingnome = callPackage ../desktops/gnome-3/extensions/tilingnome { };
