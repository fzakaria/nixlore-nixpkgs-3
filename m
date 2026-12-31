From: "CraigWatt" <87949406+CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dvdnavtex: test extraction on a generated three-title DVD
Date: Thu, 31 Dec 2026 20:10:01 +0000
Message-ID: <609935.patch.2f2c4d8d9088@nixpkgs.nixlore.dev>
In-Reply-To: <609935@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935/commits/2f2c4d8d9088d79f090e2e8e761400bd5b83fb8a
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231201001.1xNkUwkDgfDHyDwYpGWFQwNQbkPLWRijVaIWBY7ccE4@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/dv/dvdnavtex/package.nix |  5 +++++
 pkgs/by-name/dv/dvdnavtex/test.nix    | 32 +++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/dv/dvdnavtex/test.nix

diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
index 8dc5949393d1..210976357d32 100644
--- a/pkgs/by-name/dv/dvdnavtex/package.nix
+++ b/pkgs/by-name/dv/dvdnavtex/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  callPackage,
   pkg-config,
   libdvdread,
 }:
@@ -42,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests.extraction = callPackage ./test.nix {
+    dvdnavtex = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Extract DVD-Video titles as VOB files and count navigation packets";
     homepage = "https://github.com/CraigWatt/dvdnavtex";
diff --git a/pkgs/by-name/dv/dvdnavtex/test.nix b/pkgs/by-name/dv/dvdnavtex/test.nix
new file mode 100644
index 000000000000..b531a961395a
--- /dev/null
+++ b/pkgs/by-name/dv/dvdnavtex/test.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  runCommand,
+  dvdnavtex,
+  dvdauthor,
+  ffmpeg-headless,
+}:
+
+runCommand "dvdnavtex-extraction"
+  {
+    nativeBuildInputs = [
+      dvdauthor
+      ffmpeg-headless
+    ];
+    VIDEO_FORMAT = "NTSC";
+    DVDNAVTEX_EXE = lib.getExe dvdnavtex;
+  }
+  ''
+    for n in 1 2 3; do
+      ffmpeg -nostdin -loglevel error \
+        -f lavfi -i 'testsrc2=size=720x480:rate=30000/1001' \
+        -f lavfi -i "sine=frequency=$((n * 100)):sample_rate=48000" \
+        -t "$n" -target ntsc-dvd "title$n.mpg"
+      dvdauthor -o fixture -t "title$n.mpg"
+    done
+    dvdauthor -o fixture -T
+
+    export DVD_FIXTURE="$PWD/fixture"
+    cd ${dvdnavtex.src}
+    bash tests/integration.sh
+    touch "$out"
+  ''
