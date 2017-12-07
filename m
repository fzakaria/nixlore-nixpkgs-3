From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Thu, 07 Dec 2017 02:35:02 +0000
Message-ID: <24986.c349844012@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349844012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden Simply replacing the `checkPhase` should be sufficient

```diff
--- a/pkgs/applications/misc/onboard/default.nix
+++ b/pkgs/applications/misc/onboard/default.nix
@@ -3,6 +3,7 @@
 , aspellWithDicts
 , at_spi2_core ? null
 , atspiSupport ? true
+, dbus
 , bash
 , glib
 , glibcLocales
@@ -57,6 +59,7 @@ in python3.pkgs.buildPythonApplication rec {
     hunspellDicts.es-es
     hunspellDicts.it-it
 
+    dbus.daemon
     python3.pkgs.nose
   ];
 
@@ -147,6 +151,12 @@ in python3.pkgs.buildPythonApplication rec {
     glib-compile-schemas $out/share/glib-2.0/schemas/
   '';
 
+  checkPhase = ''
+    dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+      python setup.py test
+  '';
+
   meta = {
     homepage = https://launchpad.net/onboard;
     description = "An onscreen keyboard useful for tablet PC users and for mobility impaired users.";
```

Though now it seems to hang for me.
