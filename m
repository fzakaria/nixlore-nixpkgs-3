From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebot: init at 4.8.5
Date: Sat, 31 Aug 2019 21:35:51 +0000
Message-ID: <67849.patch.67cbdaed40cf@nixpkgs.nixlore.dev>
In-Reply-To: <67849@nixpkgs.nixlore.dev>
References: <67849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67849/commits/67cbdaed40cf77831306ab563df81bf19c428c60
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/filebot/default.nix | 58 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/applications/video/filebot/default.nix

diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
new file mode 100644
index 000000000000..dd17bfc9cbd9
--- /dev/null
+++ b/pkgs/applications/video/filebot/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchurl, openjdk8, makeWrapper, autoPatchelfHook
+
+, zlib, libzen, libmediainfo, curl, libmms, glib
+}:
+
+let
+  curlWithGnuTls = curl.override { gnutlsSupport = true; sslSupport = false; };
+
+in
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "filebot";
+  version = "4.8.5";
+
+  src = fetchurl {
+    # This is a closed-source application, hence downloading a binary package.
+    url = "https://get.filebot.net/filebot/FileBot_4.8.5/FileBot_4.8.5-portable.tar.xz";
+    sha256 = "1c2a97rkv57cvy4arnmw9f3zdvxwb5zfvr9iqgpn9rkda00f2hy8";
+  };
+
+  unpackPhase = ''tar xvf $src'';
+
+  nativeBuildInputs = [ makeWrapper autoPatchelfHook
+                        # The following are lib dependencies for autoPatchelfHook to work.
+                        stdenv.cc.cc.lib zlib libzen libmediainfo curlWithGnuTls libmms glib ];
+
+  buildPhase = '''';
+  installPhase = ''
+    mkdir -p $out/opt
+    # Since FileBot has depenencies on relative paths between files, all required files are copied to the same location as is.
+    cp -r filebot.sh lib/ jar/ $out/opt/
+    mkdir -p $out/bin
+    # Filebot writes to $APP_DATA, which fails due to read-only filesystem. Using current user .local directory instead.
+    substituteInPlace $out/opt/filebot.sh \
+      --replace 'APP_DATA="$FILEBOT_HOME/data/$USER"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \
+      --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license'
+    wrapProgram $out/opt/filebot.sh \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ openjdk8 ]}
+    # Expose the binary in bin to make runnable.
+    ln -s $out/opt/filebot.sh $out/bin/filebot
+  '';
+
+  patchPhase = '''';
+
+  meta = with stdenv.lib; {
+    description = "The ultimate TV and Movie Renamer";
+    longDescription = ''
+      FileBot is the ultimate tool for organizing and renaming your Movies, TV
+      Shows and Anime as well as fetching subtitles and artwork. It's smart and
+      just works.
+    '';
+    homepage = https://filebot.net;
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ gleber ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81fae113b0a9..d6b4c38c196b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1622,6 +1622,8 @@ in
     bison = bison2;
   };
 
+  filebot = callPackage ../applications/video/filebot {};
+
   fileshelter = callPackage ../servers/web-apps/fileshelter { };
 
   firecracker = callPackage ../applications/virtualization/firecracker { };
