From: "luc65r" <lucas.r065@yahoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deezloader-remix: init at 4.3.0
Date: Sun, 12 Apr 2020 17:36:26 +0000
Message-ID: <85091.patch.4ba6fc4a077c@nixpkgs.nixlore.dev>
In-Reply-To: <85091@nixpkgs.nixlore.dev>
References: <85091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85091/commits/4ba6fc4a077c4d69268257c90d053e03e665b610
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/deezloader-remix/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/audio/deezloader-remix/default.nix

diff --git a/pkgs/tools/audio/deezloader-remix/default.nix b/pkgs/tools/audio/deezloader-remix/default.nix
new file mode 100644
index 000000000000..9b4f41a4526e
--- /dev/null
+++ b/pkgs/tools/audio/deezloader-remix/default.nix
@@ -0,0 +1,30 @@
+{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3 }:
+
+let
+  pname = "deezloader-remix";
+  version = "4.3.0";
+in
+appimageTools.wrapType2 rec {
+  name = "${pname}-${version}";
+  src = fetchurl {
+    url = "https://www.dropbox.com/s/nmznos9sxg72nlf/Deezloader_Remix_4.3.0-x86_64.appimage?dl=0";
+    sha256 = "17v3gbliymzsmzjvwhz3z6bz86fpxcfzvnzafnlbrg8ikds3kamc";
+  };
+
+  profile = ''
+    export LC_ALL=C.UTF-8
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [ p.at-spi2-atk p.at-spi2-core ];
+  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
+
+  meta = with lib; {
+    description = "Download songs, playlists and albums directly from Deezer's Server";
+    homepage = "https://notabug.org/RemixDevs/DeezloaderRemix";
+    license = licenses.gpl3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ luc65r ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a32d3dc3fd2b..dcbb2ab65d31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2850,6 +2850,8 @@ in
 
   deer = callPackage ../shells/zsh/zsh-deer { };
 
+  deezloader-remix = callPackage ../tools/audio/deezloader-remix { };
+
   detox = callPackage ../tools/misc/detox { };
 
   devilspie2 = callPackage ../applications/misc/devilspie2 {
