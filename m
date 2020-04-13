From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tigervnc: add tests as passthru
Date: Mon, 13 Apr 2020 04:02:54 +0000
Message-ID: <85124.patch.fc496ee3cc1b@nixpkgs.nixlore.dev>
In-Reply-To: <85124@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124/commits/fc496ee3cc1bedf83da232ee216cb9130f58cbd1
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  2 +-
 nixos/tests/tigervnc.nix              | 50 +++++++++++++++++++++++++++
 nixos/tests/vnc.nix                   | 50 ---------------------------
 pkgs/tools/admin/tigervnc/default.nix |  6 +++-
 4 files changed, 56 insertions(+), 52 deletions(-)
 create mode 100644 nixos/tests/tigervnc.nix
 delete mode 100644 nixos/tests/vnc.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c54d3d8c742f..d01cdb612860 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -314,7 +314,7 @@ in
   vault = handleTest ./vault.nix {};
   victoriametrics = handleTest ./victoriametrics.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
-  vnc = handleTest ./vnc.nix {};
+  tigervnc = handleTest ./tigervnc.nix {};
   wg-quick = handleTest ./wireguard/wg-quick.nix {};
   wireguard = handleTest ./wireguard {};
   wireguard-generated = handleTest ./wireguard/generated.nix {};
diff --git a/nixos/tests/tigervnc.nix b/nixos/tests/tigervnc.nix
new file mode 100644
index 000000000000..9ba528fc97f2
--- /dev/null
+++ b/nixos/tests/tigervnc.nix
@@ -0,0 +1,50 @@
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+
+let
+  makeVNCTest = name: vncPackage: (import ./make-test-python.nix ({
+    inherit name;
+    meta = with pkgs.stdenv.lib.maintainers; {
+      maintainers = [ iblech ];
+    };
+
+    nodes = {
+      server = { pkgs, ...}: {
+        environment.systemPackages = [ vncPackage pkgs.xorg.xwininfo pkgs.xteddy ];
+        networking.firewall.allowedTCPPorts = [ 5901 ];
+      };
+
+      client = { pkgs, ... }: {
+        imports = [ ./common/x11.nix ];
+        environment.systemPackages = [ vncPackage ];
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      for host in [server, client]:
+          host.succeed("mkdir /root/.vnc")
+          host.succeed("echo foobar | vncpasswd -f > /root/.vnc/passwd")
+
+      server.succeed("vncserver -geometry 1234x567 :1")
+      server.succeed("DISPLAY=:1 xwininfo -root | grep 1234x567")
+      server.execute("DISPLAY=:1 xteddy &")
+
+      client.wait_for_x()
+      client.execute("vncviewer server:1 &")
+      client.wait_for_window(r"VNC")
+      client.screenshot("screenshot")
+
+      server.succeed("vncserver -kill :1")
+    '';
+  }) { inherit system; });
+
+in with pkgs; {
+  testTigerVNC = makeVNCTest "tigervnc" tigervnc;
+  testTightVNC = makeVNCTest "tightvnc" tightvnc;
+}
diff --git a/nixos/tests/vnc.nix b/nixos/tests/vnc.nix
deleted file mode 100644
index 9ba528fc97f2..000000000000
--- a/nixos/tests/vnc.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ system ? builtins.currentSystem
-, config ? {}
-, pkgs ? import ../.. { inherit system config; }
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-
-let
-  makeVNCTest = name: vncPackage: (import ./make-test-python.nix ({
-    inherit name;
-    meta = with pkgs.stdenv.lib.maintainers; {
-      maintainers = [ iblech ];
-    };
-
-    nodes = {
-      server = { pkgs, ...}: {
-        environment.systemPackages = [ vncPackage pkgs.xorg.xwininfo pkgs.xteddy ];
-        networking.firewall.allowedTCPPorts = [ 5901 ];
-      };
-
-      client = { pkgs, ... }: {
-        imports = [ ./common/x11.nix ];
-        environment.systemPackages = [ vncPackage ];
-      };
-    };
-
-    testScript = ''
-      start_all()
-
-      for host in [server, client]:
-          host.succeed("mkdir /root/.vnc")
-          host.succeed("echo foobar | vncpasswd -f > /root/.vnc/passwd")
-
-      server.succeed("vncserver -geometry 1234x567 :1")
-      server.succeed("DISPLAY=:1 xwininfo -root | grep 1234x567")
-      server.execute("DISPLAY=:1 xteddy &")
-
-      client.wait_for_x()
-      client.execute("vncviewer server:1 &")
-      client.wait_for_window(r"VNC")
-      client.screenshot("screenshot")
-
-      server.succeed("vncserver -kill :1")
-    '';
-  }) { inherit system; });
-
-in with pkgs; {
-  testTigerVNC = makeVNCTest "tigervnc" tigervnc;
-  testTightVNC = makeVNCTest "tightvnc" tightvnc;
-}
diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
index 0bb291d797ba..30cfefaa38b0 100644
--- a/pkgs/tools/admin/tigervnc/default.nix
+++ b/pkgs/tools/admin/tigervnc/default.nix
@@ -6,7 +6,9 @@
 , libGLU
 , gnutls, pam, nettle
 , xterm, openssh, perl
-, makeWrapper}:
+, makeWrapper
+, nixosTests
+}:
 
 with stdenv.lib;
 
@@ -95,6 +97,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests.tigervnc = nixosTests.tigervnc;
+
   meta = {
     homepage = "https://tigervnc.org/";
     license = stdenv.lib.licenses.gpl2Plus;
