From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m4b-tool: init at 0.4.2
Date: Sat, 16 May 2020 16:34:28 +0000
Message-ID: <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
In-Reply-To: <87957@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957/commits/05714b0165d9207f63d1e10bb1ae63858024655d
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/m4b-tool/default.nix | 47 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/audio/m4b-tool/default.nix

diff --git a/pkgs/tools/audio/m4b-tool/default.nix b/pkgs/tools/audio/m4b-tool/default.nix
new file mode 100644
index 000000000000..b8bb301fa967
--- /dev/null
+++ b/pkgs/tools/audio/m4b-tool/default.nix
@@ -0,0 +1,47 @@
+{ fetchurl
+, makeWrapper
+, mp4v2
+, php
+, stdenv
+, # By default m4b-tool will try to use the lbfdk_aac encoder (which cannot
+  # be built by default with ffmpeg due to licensing) but will fall back to
+  # ffmpeg's own aac encoder and issue a warning about the resulting audio
+  # quality. To silence this warning override ffmpeg with fdk-enabled ffmpeg
+  # e.g. ffmpeg-full.override { fdkaacExtlib = true; nonfreeLicensing = true; }
+  ffmpeg
+, fdkAacSupport ? true
+, fdk-aac-encoder
+,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "m4b-tool";
+  version = "0.4.2";
+
+  src = fetchurl {
+    url = "https://github.com/sandreas/m4b-tool/releases/download/v.${version}/m4b-tool.phar";
+    sha256 = "36b40a4867883688605597133f2055bb95ec964ff51be7bd30a3d18b25511e94";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  propagatedBuildInputs = [ ffmpeg mp4v2 ]
+    ++ stdenv.lib.optional fdkAacSupport fdk-aac-encoder;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D $src $out/libexec/m4b-tool/m4b-tool.phar
+    makeWrapper ${php}/bin/php $out/bin/m4b-tool \
+    --add-flags "$out/libexec/m4b-tool/m4b-tool.phar" \
+    --set PATH "${fdk-aac-encoder}/bin/:$PATH"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A command line utility to merge, split and chapterize audiobook files such as mp3, ogg, flac, m4a or m4b";
+    license = licenses.mit;
+    homepage = "https://github.com/sandreas/m4b-tool";
+    maintainers = [ maintainers.lunik1 ] ++ teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 259a468b6863..f4ad82fd2a85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5179,6 +5179,8 @@ in
 
   kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
 
+  m4b-tool = callPackage ../tools/audio/m4b-tool { };
+
   ma1sd = callPackage ../servers/ma1sd { };
 
   mailcatcher = callPackage ../development/web/mailcatcher { };
