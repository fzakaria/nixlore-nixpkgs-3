From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_gnome-photos:_3.32.0_=E2=86=92_3.32.1?=
Date: Fri, 23 Aug 2019 02:17:42 +0000
Message-ID: <67318.c524145998@nixpkgs.nixlore.dev>
In-Reply-To: <67318@nixpkgs.nixlore.dev>
References: <67318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67318#issuecomment-524145998
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following debug patch

```diff
diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
index cca98c43dc7..6b3b3f7d0ad 100644
--- a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
+++ b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
@@ -4,7 +4,17 @@
 
 with lib;
 
-{
+let
+  package = pkgs.at-spi2-core.overrideAttrs (attrs: {
+    nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.makeWrapper ];
+
+    postFixup = ''
+      wrapProgram $out/libexec/at-spi-bus-launcher \
+        --prefix XDG_DATA_DIRS : ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}
+    '';
+  });
+
+in {
 
   ###### interface
 
@@ -30,9 +40,9 @@
 
   config = mkMerge [
     (mkIf config.services.gnome3.at-spi2-core.enable {
-      environment.systemPackages = [ pkgs.at-spi2-core ];
-      services.dbus.packages = [ pkgs.at-spi2-core ];
-      systemd.packages = [ pkgs.at-spi2-core ];
+      environment.systemPackages = [ package ];
+      services.dbus.packages = [ package ];
+      systemd.packages = [ package ];
     })
 
     (mkIf (!config.services.gnome3.at-spi2-core.enable) {
diff --git a/nixos/tests/gnome-photos.nix b/nixos/tests/gnome-photos.nix
index 74c1aea4db2..aa5c4d8def0 100644
--- a/nixos/tests/gnome-photos.nix
+++ b/nixos/tests/gnome-photos.nix
@@ -16,6 +16,7 @@
 
   testScript = ''
     $machine->waitForX;
-    $machine->succeed("gnome-desktop-testing-runner -d '${pkgs.gnome-photos.installedTests}/share'");
+    $machine->execute("env G_MESSAGES_DEBUG=all gnome-desktop-testing-runner -d '${pkgs.gnome-photos.installedTests}/share' gnome-photos/basic.py.test");
+    $machine->execute("cat /tmp/dogtail-root/logs/.basic-wrapped_*_debug");
   '';
 })

```

all warnings disappear but the test is still failing:

```
machine: running command: env G_MESSAGES_DEBUG=all gnome-desktop-testing-runner -d '/nix/store/0vw0sgclpn171hnnivvwgwpsgsdms6y5-gnome-photos-3.32.1-installedTests/share' gnome-photos/basic.py.test
machine# [   26.102431] dbus-daemon[803]: [session uid=0 pid=801] Activating service name='org.a11y.Bus' requested by ':1.0' (uid=0 pid=839 comm="/nix/store/2zqdjd1xrg4nljkkxi9mw6bgy132rz1x-python")
machine# [   26.194530] dbus-daemon[803]: [session uid=0 pid=801] Successfully activated service 'org.a11y.Bus'
machine# [   26.238909] org.a11y.Bus[803]: dbus-daemon[855]: Activating service name='org.a11y.atspi.Registry' requested by ':1.0' (uid=0 pid=839 comm="/nix/store/2zqdjd1xrg4nljkkxi9mw6bgy132rz1x-python")
machine# [   26.423570] org.a11y.Bus[803]: dbus-daemon[855]: Successfully activated service 'org.a11y.atspi.Registry'
machine# [   26.438842] org.a11y.Bus[803]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
machine# [   26.591853] dbus-daemon[803]: [session uid=0 pid=801] Activating service name='ca.desrt.dconf' requested by ':1.3' (uid=0 pid=839 comm="/nix/store/2zqdjd1xrg4nljkkxi9mw6bgy132rz1x-python")
machine# [   26.695121] dbus-daemon[803]: [session uid=0 pid=801] Successfully activated service 'ca.desrt.dconf'
machine# [   27.006613] gnome-desktop-testing-runner[837]: Executing: gnome-photos/basic.py.test
machine# [   27.590633] gnome-desktop-testing-runner[837]: FAIL: gnome-photos/basic.py.test (Child process exited with code 1)
machine# [   27.613062] gnome-desktop-testing-runner[837]: SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.7s; system=0.5s; maxrss=67848
```

It succeeds in my user session:

`nix run -f . gnome-desktop-testing ostree -c env G_MESSAGES_DEBUG=all gnome-desktop-testing-runner -d $(nix-build -A gnome-photos.installedTests --no-out-link)/share gnome-photos/basic.py.test`
