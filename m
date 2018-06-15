From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] anbox: add dbus service
Date: Fri, 15 Jun 2018 18:45:48 +0000
Message-ID: <42076.patch.528d8bc4c4cc@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/528d8bc4c4cccb5e2f81aad46ef77760f2b18aec
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/anbox/default.nix          | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index ebfd45a5f508..a25b1c7f89d4 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -118,7 +118,7 @@ in {
   exe = stdenv.mkDerivation {
     name = "anbox-${version}";
     inherit src meta;
-  
+
     nativeBuildInputs = [ cmake pkgconfig ];
 
     buildInputs = [
@@ -135,17 +135,33 @@ in {
       substituteInPlace scripts/gen-emugl-entries.py --replace '/usr/bin/env python2' "${python2}/bin/python"
     '';
     cmakeFlags = "-DCMAKE_INSTALL_LIBDIR=lib";
-  
+
     postInstall = ''
-      cat > $out/bin/runme <<EOF
+      mkdir -p $out/share/dbus-1/services/
+      cat <<END > $out/share/dbus-1/services/org.anbox.service
+      [D-BUS Service]
+      Name=org.anbox
+      Exec=$out/libexec/anbox-session-manager
+      END
+
+      mkdir $out/libexec
+      cat > $out/libexec/anbox-session-manager <<EOF
       #!${bash}/bin/bash
+      exec $out/bin/anbox session-manager
+      EOF
+      chmod +x $out/libexec/anbox-session-manager
 
-      $out/bin/anbox session-manager &
-      ${coreutils}/bin/sleep 2
+      cat > $out/bin/anbox-application-manager <<EOF
+      #!${bash}/bin/bash
+      ${systemd}/bin/busctl --user call \
+         org.freedesktop.DBus \
+         /org/freedesktop/DBus \
+         org.freedesktop.DBus \
+         StartServiceByName "su" org.anbox 0
 
       $out/bin/anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity
       EOF
-      chmod +x $out/bin/runme
+      chmod +x $out/bin/anbox-application-manager
 
       wrapProgram "$out/bin/anbox" --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [libglvnd]}
     '';
