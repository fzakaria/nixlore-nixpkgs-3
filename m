From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq1: 1.10.10 -> 1.10.13
Date: Sat, 28 Nov 2026 09:02:58 +0000
Message-ID: <594509.patch.209a236ca5c2@nixpkgs.nixlore.dev>
In-Reply-To: <594509@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509/commits/209a236ca5c23887769c8f2651c3cc473a52ab85
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisq 1.10.11 replaced netlayer with its own Tor library and now runs the Tor
of its bundle inside the sandy sandbox (Landlock on Linux). The bundle changed
too: tor no longer sits in tor-binary-linux64-*.jar as native/linux/x64/
tor.tar.xz, but in tor.zip inside the jar of the Tor library (tor-1.0.4.jar in
this release), next to its libevent and OpenSSL. The sandbox lets Tor read
only its own directory, its data directory and its ELF interpreter, whose
store path sandy grants from its minimal system set.

The old approach of replacing the bundled tor with Nixpkgs' tor therefore no
longer works: tor in the store needs libraries from the store, which the
sandbox hides, and its interpreter is a store path too.

Instead, keep the Tor of the bundle, which is the binary Bisq's specification
calls for and the one covered by the signed .deb that this package verifies,
and add what upstream expects from the distribution
(docs/specifications/network/tor-startup.md): glibc and zlib. The programs of
the bundle get the store's glibc as their interpreter, and the libraries they
need are copied into the bundle, where tor's LD_LIBRARY_PATH already points
and where the sandbox lets Tor read them. The copies sit in a compressed
archive, so the store paths are also listed in
$out/share/bisq1/bundled-tor-libs to keep them in the package's closure. The
system's tor is no longer a runtime dependency; util-linux provides setsid,
with which the Tor library starts Tor in a session of its own.

The build does not enumerate what the bundle layout decides, so that a
release which bumps the Tor library or adds a pluggable transport needs no
packaging change, and a change of the bundle layout fails the build instead
of a bridge at runtime. The buildPhase patches every jar named
tor-<version>.jar which carries the tor.zip resource (the classpath order of
lib/app/* is unspecified), patches the interpreter of every dynamically
linked program of the bundle, and verifies that each of them loads with the
bundle directory as its only library search path, which is what the sandbox
provides.

The repacked archives are byte-reproducible: their entries carry normalised
timestamps and a sorted order, and the desktop icons keep the build time out
of their metadata.

Bisq's Tor installer decides whether to reuse the Tor bundle it extracted into
the user's home directory by comparing a version string derived only from
upstream's tor.version. Since this package repacks the bundle and embeds the
store's glibc and zlib, a Nix-side update with the same upstream version would
otherwise leave users running the old extracted copy, including its
interpreter path to the old glibc store path after garbage collection. The
launcher therefore keys the cache to a hash of the repacked jar and removes
bin/version, the version file of the new Tor library layout, when that hash
changes.

Verified: two realizations of the derivation hash identically, and the Tor
from the result bootstraps to 100% under the unmodified sandy policy of the
bundle (linux.toml: filesystem.view = "policy", no access to the store beyond
the interpreter), both with the sandbox's own private network and egress
broker, and with host networking.

Finally, I ran the desktop application myself and verified that it works.

Assisted-by: GLM-5.3 Flash and DeepSeek 4.1 Flash on Neuralwatt
---
 pkgs/by-name/bi/bisq1/package.nix | 139 ++++++++++++++++++++++++++----
 pkgs/by-name/bi/bisq1/sources.nix |   6 +-
 2 files changed, 127 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
index e5ca6ad35ec8..c66b712b423c 100644
--- a/pkgs/by-name/bi/bisq1/package.nix
+++ b/pkgs/by-name/bi/bisq1/package.nix
@@ -10,10 +10,15 @@
   zulu21,
   dpkg,
   zip,
-  xz,
+  unzip,
+  patchelf,
   gnupg,
   coreutils,
-  tor,
+  util-linux,
+
+  # The libraries which the Tor expert bundle expects from the distribution.
+  glibc,
+  zlib,
 
   # Native libraries required by the JavaFX natives that Bisq extracts from its bundled
   # javafx-graphics jar into ~/.openjfx/cache at runtime. Those .so files are
@@ -78,6 +83,24 @@ let
   bisq-launcher =
     args:
     writeShellScript "bisq-launcher" ''
+      if [ -n "''${HOME:-}" ]; then
+        torRoot="$HOME/.local/share/Bisq"
+        found=""
+        for torDir in "$torRoot"/*/tor; do
+          [ -d "$torDir" ] || continue
+          found=1
+          stamp="$torDir/bin/.nix-tor-bundle"
+          if [ "$(cat "$stamp" 2>/dev/null)" != "@torBundleId@" ]; then
+            if mkdir -p "$torDir/bin" && rm -f "$torDir/bin/version"; then
+              printf '%s\n' "@torBundleId@" > "$stamp"
+            fi
+          fi
+        done
+        if [ -z "$found" ] && mkdir -p "$torRoot/btc_mainnet/tor/bin"; then
+          printf '%s\n' "@torBundleId@" > "$torRoot/btc_mainnet/tor/bin/.nix-tor-bundle"
+        fi
+      fi
+
       exec "${lib.getExe jdk}" \
         ${bisqJvmArgs} \
         ${nixpkgsJvmArgs} \
@@ -103,9 +126,25 @@ let
     };
   };
 
+  # The Tor which Bisq runs comes with the .deb; the system's tor is unused.
+  # The Java Tor library (tor-<version>.jar) starts Tor in a session of its
+  # own with setsid, which it looks up in PATH and which util-linux provides.
   binPath = lib.makeBinPath [
     coreutils
-    tor
+    util-linux
+  ];
+
+  # The Tor bundle brings its own libevent and OpenSSL, but expects glibc and
+  # zlib from the system (bisq/docs/specifications/network/tor-startup.md).
+  # Bisq runs Tor in the sandy sandbox, which grants Tor's ELF interpreter from
+  # the store but no other store path, so these copies go into the bundle.
+  torBundleLibs = [
+    "libc.so.6"
+    "libm.so.6"
+    "libdl.so.2"
+    "libpthread.so.0"
+    # The pluggable transports use it for name resolution.
+    "libresolv.so.2"
   ];
 
   libraryPath = lib.makeLibraryPath [
@@ -169,11 +208,18 @@ stdenv.mkDerivation (finalAttrs: {
     dpkg
     imagemagick
     makeBinaryWrapper
+    patchelf
+    unzip
     zip
-    xz
     gnupg
   ];
 
+  # Host dependencies of which the build ships copies inside the Tor bundle.
+  buildInputs = [
+    glibc
+    zlib
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "bisq";
@@ -209,14 +255,66 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # Replace the Tor binary bundled in tor-binary-linux64-*.jar
-    # (native/linux/x64/tor.tar.xz) with the Tor binary from Nixpkgs. The
-    # bundled tor is a dynamically-linked ELF expecting the
-    # /lib64/ld-linux-x86-64.so.2 interpreter, which does not exist on NixOS.
-    makeWrapper ${lib.getExe' tor "tor"} ./tor
-    mkdir -p native/linux/x64
-    tar -cf - ./tor | xz > native/linux/x64/tor.tar.xz
-    zip opt/bisq/lib/app/tor-binary-linux64-*.jar native/linux/x64/tor.tar.xz >/dev/null
+    # The Tor expert bundle (tor-expert-bundle-*.tar.gz) inside the jar of the
+    # Java Tor library is built for a distribution which has glibc in /lib64
+    # and zlib in the system: its programs name /lib64/ld-linux-x86-64.so.2 as
+    # their interpreter, and tor links against libz.so.1. Bisq runs them in a
+    # sandy sandbox which lets them read nothing but their own directory, their
+    # data directory and their ELF interpreter, so the interpreter has to point
+    # into the store.
+    ldso=${glibc}/lib/ld-linux-x86-64.so.2
+
+    # The jar is named after the version of the Tor library, which releases
+    # bump without a change of the bundle layout. Patch every jar which has
+    # the resource; the classpath order of lib/app/* is unspecified.
+    for jar in opt/bisq/lib/app/tor-[0-9]*.jar; do
+      unzip -l "$jar" tor.zip >/dev/null 2>&1 || continue
+      unzip -qo "$jar" tor.zip
+      rm -rf tor-bundle
+      mkdir tor-bundle
+      unzip -q tor.zip -d tor-bundle
+      rm tor.zip
+
+      pushd tor-bundle
+      # Every dynamically-linked program of the bundle: the set grows with
+      # the pluggable transports which upstream adds. Libraries carry an
+      # interpreter of their own (glibc's libc does), but a loader never
+      # execs it, and unpatched copies stay identical to the store.
+      elfs=$(find . -type f -not -name '*.so*' | while read -r f; do
+        if readelf -l "$f" 2>/dev/null | grep INTERP > /dev/null; then
+          echo "$f"
+        fi
+      done)
+      for f in $elfs; do
+        patchelf --set-interpreter "$ldso" "$f"
+      done
+      for lib in ${lib.escapeShellArgs torBundleLibs}; do
+        cp -L "${glibc}/lib/$lib" .
+      done
+      cp -L ${zlib}/lib/libz.so.1 .
+
+      # The sandbox leaves the bundle directory as the only library search
+      # path besides the interpreter: fail the build when a program of the
+      # bundle would not load there, as it does when the copies above miss a
+      # library of the bundle.
+      for f in $elfs; do
+        trace=$(LD_LIBRARY_PATH=$PWD LD_TRACE_LOADED_OBJECTS=1 "$ldso" "$f" || true)
+        if grep -q "not found" <<<"$trace"; then
+          echo "Libraries of $f unresolved from the bundle directory:" >&2
+          printf '%s\n' "$trace" >&2
+          exit 1
+        fi
+      done
+
+      # Normalise the timestamps which zip stores, so that rebuilds of the
+      # package are reproducible.
+      find . -exec touch -d @0 {} +
+      find . -mindepth 1 -printf '%P\n' | LC_ALL=C sort | zip -qX ../tor.zip -@
+      popd
+
+      touch -d @0 tor.zip
+      zip -qX "$jar" tor.zip
+    done
 
     runHook postBuild
   '';
@@ -227,17 +325,28 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib $out/bin
     cp -r opt/bisq/lib/app $out/lib
 
-    install -D -m 777 ${bisq-launcher ""} $out/bin/bisq
+    # Bisq reuses an extracted Tor bundle based only on its own version string,
+    # so key the cache to this package's repacked bundle too.
+    torBundleId=$(sha256sum opt/bisq/lib/app/tor-[0-9]*.jar | sha256sum | cut -d' ' -f1)
+    export torBundleId
+
+    # The libraries copied into the bundle are in a compressed archive, so the
+    # reference scanner cannot see the store paths they come from.
+    mkdir -p $out/share/bisq1
+    printf '%s\n' ${glibc} ${zlib} > $out/share/bisq1/bundled-tor-libs
+
+    install -D -m 755 ${bisq-launcher ""} $out/bin/bisq
     substituteAllInPlace $out/bin/bisq
     wrapProgram $out/bin/bisq --prefix PATH : ${binPath} --prefix LD_LIBRARY_PATH : ${libraryPath}
 
-    install -D -m 777 ${bisq-launcher "-Dglass.gtk.uiScale=2.0"} $out/bin/bisq-hidpi
+    install -D -m 755 ${bisq-launcher "-Dglass.gtk.uiScale=2.0"} $out/bin/bisq-hidpi
     substituteAllInPlace $out/bin/bisq-hidpi
     wrapProgram $out/bin/bisq-hidpi --prefix PATH : ${binPath} --prefix LD_LIBRARY_PATH : ${libraryPath}
 
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
-      magick opt/bisq/lib/Bisq.png -resize $size bisq.png
+      # exclude-chunk keeps the build time out of the icons.
+      magick opt/bisq/lib/Bisq.png -define png:exclude-chunk=date,time -resize $size bisq.png
       install -Dm644 -t $out/share/icons/hicolor/$size/apps bisq.png
     done
 
diff --git a/pkgs/by-name/bi/bisq1/sources.nix b/pkgs/by-name/bi/bisq1/sources.nix
index 78492946b7bd..d5f66a9198a2 100644
--- a/pkgs/by-name/bi/bisq1/sources.nix
+++ b/pkgs/by-name/bi/bisq1/sources.nix
@@ -1,8 +1,8 @@
 # Generated by ./update.sh
 {
-  version = "1.10.10";
-  deb-hash = "sha256-Glxi+VDxwJ3AM1Jel82ntWjq5hykbss6MYquRm5IAHA=";
-  sig-hash = "sha256-u10BAnhLyAY+1B4CJGPJUF6oLIhuB632MHM3VrDNNX0=";
+  version = "1.10.13";
+  deb-hash = "sha256-sDIJFfGHmSEY44MtSwb/VfpsAr5uGAQdGF5VVmpepmc=";
+  sig-hash = "sha256-LCO4jChOS8NiwZs7m8k0ZZCQcqBLZoqaodpz+VekbpU=";
   key-E222AA02-hash = "sha256-a+fUJT8nXqhOIULiXxdqVoTymE4qBIHiU7i0YJpI1RU=";
   key-4A133008-hash = "sha256-UijG3DkJNNTakVJd2wl30mDepa27n6R/Xxfl4sjt0sk=";
   key-387C8307-hash = "sha256-9tdyU9ezFRINlInvvAj6JrUQB8i4LIs9q7ZWQhDaenU=";
