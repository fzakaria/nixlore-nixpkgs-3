From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ventoy: init at 1.0.07
Date: Thu, 30 Apr 2020 09:35:12 +0000
Message-ID: <86382.patch.f09655337b69@nixpkgs.nixlore.dev>
In-Reply-To: <86382@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382/commits/f09655337b699bcc323e3b92a670d910e77035ae
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ventoy/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/ventoy/default.nix

diff --git a/pkgs/tools/misc/ventoy/default.nix b/pkgs/tools/misc/ventoy/default.nix
new file mode 100644
index 000000000000..fd0adefc743d
--- /dev/null
+++ b/pkgs/tools/misc/ventoy/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "ventoy";
+  version = "1.0.07";
+
+  src = fetchurl {
+    url = "https://github.com/ventoy/Ventoy/releases/download/v${version}/ventoy-${version}-linux.tar.gz";
+    sha256 = "13raplng4bls84yfcami69wm7wb53rmv8ml9w8974ssxvidy31vc";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    cp -r . $out
+    mkdir -p $out/bin
+    makeWrapper $out/Ventoy2Disk.sh $out/bin/ventoy
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An open source tool to create bootable USB drive for ISO files";
+    homepage = "https://ventoy.net";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4a88ffc1c2d..d9c0975ac860 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25953,6 +25953,8 @@ in
     ffmpeg = ffmpeg_4;
   };
 
+  ventoy = callPackage ../tools/misc/ventoy { };
+
   vice = callPackage ../misc/emulators/vice {
     giflib = giflib_4_1;
   };
