From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave, brave-origin: stop exporting LD_LIBRARY_PATH
Date: Sun, 20 Dec 2026 11:14:32 +0000
Message-ID: <605029.patch.66d2dca4d290@nixpkgs.nixlore.dev>
In-Reply-To: <605029@nixpkgs.nixlore.dev>
References: <605029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605029/commits/66d2dca4d2908f35f6d927bd7328049fe37b9da1
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper currently puts brave's library paths in LD_LIBRARY_PATH,
which gets inherited by external handlers launched via xdg-open. When
brave comes from a newer nixpkgs than the host desktop (i.e. unstable),
child processes fail with a glibc version mismatch.

Drop LD_LIBRARY_PATH from the wrapper and set RUNPATH directly on the
dlopen'd plugin libraries instead. With plasmaSupport enabled, also add
libstdc++.so.6 as DT_NEEDED on the main binary so host graphics drivers
do not pull in an older copy before the KDE theme loads.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../networking/browsers/brave/make-brave.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 44e60f6fca61..fe256edbef90 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -262,6 +262,17 @@ stdenv.mkDerivation {
               --set-rpath "${rpath}" $exe
       done
 
+      # Brave dlopens these, so they don't use the main executable's RUNPATH.
+      for so in $out/opt/brave.com/${optName}/{libqt6_shim,libvk_swiftshader}.so; do
+          patchelf --set-rpath "${rpath}:${makeLibraryPath [ stdenv.cc.cc ]}" $so
+      done
+
+      ${optionalString plasmaSupport ''
+        # Load our libstdc++ at startup; otherwise the session's graphics driver
+        # may load an older one first, which the KDE libraries can't use.
+        patchelf --add-needed libstdc++.so.6 $out/opt/brave.com/${optName}/${innerBinary}
+      ''}
+
       # Fix paths
       substituteInPlace $out/share/applications/{${fileBase},${appId}}.desktop \
           --replace-fail /usr/bin/${upstreamBin} $out/bin/${pname}
@@ -305,7 +316,6 @@ stdenv.mkDerivation {
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     # Add command line args to wrapGApp.
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : ${rpath}
       --prefix PATH : ${binpath}
       --suffix PATH : ${
         lib.makeBinPath [
