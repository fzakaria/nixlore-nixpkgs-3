From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcos-xfce-edition: init at 8d90e10
Date: Tue, 19 Mar 2019 21:02:19 +0000
Message-ID: <57917.patch.b50021f540ef@nixpkgs.nixlore.dev>
In-Reply-To: <57917@nixpkgs.nixlore.dev>
References: <57917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57917/commits/b50021f540ef7281ebcadddcb47c70bc771881c5
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcos-xfce-edition: init at 8d90e10
---
 .../data/themes/mcos-xfce-edition/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/themes/mcos-xfce-edition/default.nix

diff --git a/pkgs/data/themes/mcos-xfce-edition/default.nix b/pkgs/data/themes/mcos-xfce-edition/default.nix
new file mode 100644
index 000000000000..009fdb98cf4b
--- /dev/null
+++ b/pkgs/data/themes/mcos-xfce-edition/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, gtk-engine-murrine }:
+
+stdenv.mkDerivation rec {
+  name = "mcos-xfce-edition";
+
+  src = fetchFromGitHub {
+    owner = "paullinuxthemer";
+    repo = "McOS-XFCE-Edition";
+    rev = "8d90e108377e89359e69d83c83099195b6c98f10";
+    sha256 = "0vvag2gakcsd60ypgkz86s7alhddwk2axgq85v7n4hrda21nhswy";
+  };
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  installPhase = ''
+    mkdir -p $out/share/themes
+    cp -r 'McOS-XFCE-Edition-II' $out/share/themes
+    cp -r 'McOS-XFCE-Edition' $out/share/themes
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Mac OS-themes for the XFCE desktop";
+    homepage = https://github.com/paullinuxthemer/McOS-XFCE-Edition;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.linarcx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dff4cd92263..158aa918136a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18311,6 +18311,8 @@ in
 
   mcomix = callPackage ../applications/graphics/mcomix { };
 
+  mcos-xfce-edition = callPackage ../data/themes/mcos-xfce-edition { };
+
   mendeley = libsForQt5.callPackage ../applications/office/mendeley {
     gconf = pkgs.gnome2.GConf;
   };
