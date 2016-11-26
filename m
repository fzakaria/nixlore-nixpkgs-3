From: "Okasu" <oka.sux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus-font-ttf: init at 4.40.1
Date: Sat, 26 Nov 2016 20:30:31 +0000
Message-ID: <20743.patch.de925e952e47@nixpkgs.nixlore.dev>
In-Reply-To: <20743@nixpkgs.nixlore.dev>
References: <20743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20743/commits/de925e952e477153f555a3abcc911e4c843e33a1
X-GitHub-Login: gsmnv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 pkgs/data/fonts/terminus-font-ttf/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/data/fonts/terminus-font-ttf/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7e4a7168effb..11a4b14e08e9 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -323,6 +323,7 @@
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   odi = "Oliver Dunkl <oliver.dunkl@gmail.com>";
   offline = "Jaka Hudoklin <jakahudoklin@gmail.com>";
+  okasu = "Okasu <oka.sux@gmail.com>";
   olcai = "Erik Timan <dev@timan.info>";
   olejorgenb = "Ole Jørgen Brønner <olejorgenb@yahoo.no>";
   orbekk = "KJ Ørbekk <kjetil.orbekk@gmail.com>";
diff --git a/pkgs/data/fonts/terminus-font-ttf/default.nix b/pkgs/data/fonts/terminus-font-ttf/default.nix
new file mode 100644
index 000000000000..e9adc4c0422b
--- /dev/null
+++ b/pkgs/data/fonts/terminus-font-ttf/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "terminus-font-ttf-${version}";
+  version = "4.40.1";
+
+  src = fetchurl {
+    url = "http://files.ax86.net/terminus-ttf/files/${version}/terminus-ttf-${version}.zip";
+    sha256 = "c3cb690c2935123035a0b1f3bfdd9511c282dab489cd423e161a47c592edf188";
+  };
+
+  buildInputs = [unzip];
+
+  installPhase = ''
+    for i in *.ttf; do
+      local destname="$(echo "$i" | sed -E 's|-[[:digit:].]+\.ttf$|.ttf|')"
+      install -Dm 644 "$i" "$out/share/fonts/truetype/$destname"
+    done
+
+    install -Dm 644 COPYING "$out/share/doc/COPYING"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A clean fixed width TTF font";
+    longDescription = ''
+      Monospaced bitmap font designed for long work with computers
+      (TTF version, mainly for Java applications)
+    '';
+    homepage = http://files.ax86.net/terminus-ttf;
+    license = licenses.ofl;
+    maintainers = with maintainers; [ okasu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaeb78207174..c2af8edacc1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17602,4 +17602,6 @@ in
   fpm2 = callPackage ../tools/security/fpm2 { };
 
   simplenote = callPackage ../applications/misc/simplenote { };
+
+  terminus_font_ttf = callPackage ../data/fonts/terminus-font-ttf { };
 }
