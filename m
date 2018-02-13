From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Tue, 13 Feb 2018 04:41:00 +0000
Message-ID: <33371.c365149130@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-365149130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the portals with https://github.com/matthiasclasen/portal-test (follow the changes in pull requests) and now they work. The last remaining thing is adding an automated test.

I created a prototype but the `portal-test` does not build because it does not have access to GNOME platform and SDK. We cannot fetch it due to sandboxing, we will need `fetchostree` that will produce a fixed-output derivation like `fetchgit` does.

Test prototype
```patch
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -255,6 +255,7 @@
   tests.env = callTest tests/env.nix {};
   tests.ferm = callTest tests/ferm.nix {};
   tests.firefox = callTest tests/firefox.nix {};
+  tests.flatpak = callTest tests/flatpak.nix {};
   tests.firewall = callTest tests/firewall.nix {};
   tests.fleet = callTestOnTheseSystems ["x86_64-linux"] tests/fleet.nix {};
   #tests.gitlab = callTest tests/gitlab.nix {};
--- /dev/null
+++ b/nixos/tests/flatpak-portal-test.patch
@@ -0,0 +1,42 @@
+--- a/flatpak/build.sh
++++ b/flatpak/build.sh
+@@ -1,3 +1,3 @@
+ #!/bin/sh
+ 
+-flatpak-builder --force-clean --ccache --require-changes --repo=repo app org.gnome.PortalTest.json
++flatpak-builder --force-clean --require-changes --repo=repo app org.gnome.PortalTest.json
+--- a/flatpak/org.gnome.PortalTest.json
++++ b/flatpak/org.gnome.PortalTest.json
+@@ -10,23 +10,6 @@
+         "--socket=pulseaudio"
+     ],
+     "modules": [
+-        {
+-            "name": "meson",
+-            "no-autogen": true,
+-            "cleanup": [ "/bin", "/lib" ],
+-            "sources": [
+-                {
+-                    "type": "archive",
+-                    "url": "https://github.com/mesonbuild/meson/releases/download/0.36.0/meson-0.36.0.tar.gz",
+-                    "sha256": "dc087ec40dacb5e256e6ee6467f2d004faf4ef284d3c1ce5e89faa1e16540950"
+-                },
+-                {
+-                    "type": "file",
+-                    "path": "meson-makefile",
+-                     "dest-filename": "Makefile"
+-                }
+-            ]
+-        },
+         {
+             "name": "portal-test",
+             "buildsystem": "meson",
+@@ -34,7 +17,7 @@
+             "sources": [
+                 {
+                     "type": "git",
+-                    "url": "https://github.com/matthiasclasen/permission-viewer.git"
++                    "url": ".."
+                 }
+             ]
+         }
--- /dev/null
+++ b/nixos/tests/flatpak.nix
@@ -0,0 +1,48 @@
+import ./make-test.nix ({ pkgs, ... }:
+
+let
+  portal-test = with pkgs; stdenv.mkDerivation {
+    name = "portal-test";
+    src = fetchFromGitHub {
+      owner = "matthiasclasen";
+      repo = "portal-test";
+      rev = "a2468457cee72b86be51d8a0ee5911c37d6894c2";
+      sha256 = "00c7wcjawh80f9vfqm187hmv325ghl9c6r620iq4bf7q4sqj1ab6";
+    };
+    phases = [ "unpackPhase" "patchPhase" "buildPhase" "installPhase" ];
+    patches = [ ./flatpak-portal-test.patch ];
+    buildInputs = [ flatpak-builder gitMinimal libdwarf ];
+    buildPhase = ''
+      cd flatpak
+      ./build.sh
+    '';
+    installPhase = ''
+      cp -r repo $out/repo
+    '';
+  };
+in {
+  name = "flatpak";
+  meta = {
+    maintainers = pkgs.flatpak.meta.maintainers;
+  };
+
+  machine =
+    { config, pkgs, ... }:
+
+    {
+      imports = [ ./common/x11.nix ];
+      services.flatpak.enable = true;
+    };
+
+  testScript =
+    ''
+      $machine->waitForX;
+      $machine->execute("flatpak remote-add --user --no-gpg-verify portal-test ${portal-test}/repo");
+      $machine->execute("flatpak install --user portal-test org.gnome.PortalTest");
+      $machine->execute("flatpak run org.gnome.PortalTest");
+      $machine->waitForWindow(qr/Portal Test/);
+      $machine->succeed("xwininfo -root -tree | grep 'Portal Test'");
+      $machine->screenshot("screen");
+    '';
+
+})
```
Sources:
* http://docs.flatpak.org/en/latest/distributing-applications.html
* https://blogs.gnome.org/alexl/2017/02/10/maintaining-a-flatpak-repository/
* https://ostree.readthedocs.io/en/latest/manual/repository-management/
* https://handbrake.fr/docs/en/1.0.0/developer/flatpak-repo.html
