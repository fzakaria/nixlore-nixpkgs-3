From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emby: init at 3.0.5930
Date: Sat, 23 Apr 2016 14:30:37 +0000
Message-ID: <14925.patch.dd16ab92dc7f@nixpkgs.nixlore.dev>
In-Reply-To: <14925@nixpkgs.nixlore.dev>
References: <14925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14925/commits/dd16ab92dc7f11c83d74c58f8eb94c7d40191623
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/emby/default.nix   | 35 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/emby/default.nix

diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
new file mode 100644
index 000000000000..26ac26f67c1a
--- /dev/null
+++ b/pkgs/servers/emby/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, unzip, sqlite }:
+
+stdenv.mkDerivation rec {
+  name = "emby-${version}";
+  version = "3.0.5930";
+
+  src = fetchurl {
+    url = "https://github.com/MediaBrowser/Emby/releases/download/${version}/Emby.Mono.zip";
+    sha256 = "0498v7wng13c9n8sjfaq0b8p933vn7hk5icsranm39bkh3jqgdwf";
+  };
+
+  buildInputs = [ unzip ];
+  propagatedBuildInputs = [ sqlite ];
+
+  # Need to set sourceRoot as unpacker will complain about multiple directory output
+  sourceRoot = ".";
+
+  patchPhase = ''
+    substituteInPlace System.Data.SQLite.dll.config --replace libsqlite3.so ${sqlite.out}/lib/libsqlite3.so
+    substituteInPlace MediaBrowser.Server.Mono.exe.config --replace ProgramData-Server "/var/lib/emby/ProgramData-Server"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/bin
+  '';
+
+  meta = {
+    description = "MediaBrowser - Bring together your videos, music, photos, and live television";
+    homepage = http://emby.media/;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.fadenb ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5b11fdbd35..6cd3c72e89f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -754,6 +754,8 @@ in
 
   elementary-icon-theme = callPackage ../data/icons/elementary-icon-theme { };
 
+  emby = callPackage ../servers/emby { };
+
   enca = callPackage ../tools/text/enca { };
 
   ent = callPackage ../tools/misc/ent { };
