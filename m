From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tigervnc, tightvnc: add basic tests
Date: Mon, 13 Apr 2020 04:02:53 +0000
Message-ID: <85124.patch.d78a845c8c99@nixpkgs.nixlore.dev>
In-Reply-To: <85124@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124/commits/d78a845c8c99cf342f9aec606de40deae023418e
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/vnc.nix       | 50 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 nixos/tests/vnc.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5819879b30e9..c54d3d8c742f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -314,6 +314,7 @@ in
   vault = handleTest ./vault.nix {};
   victoriametrics = handleTest ./victoriametrics.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  vnc = handleTest ./vnc.nix {};
   wg-quick = handleTest ./wireguard/wg-quick.nix {};
   wireguard = handleTest ./wireguard {};
   wireguard-generated = handleTest ./wireguard/generated.nix {};
diff --git a/nixos/tests/vnc.nix b/nixos/tests/vnc.nix
new file mode 100644
index 000000000000..9ba528fc97f2
--- /dev/null
+++ b/nixos/tests/vnc.nix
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
