From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seabreeze: udev rules not installed
Date: Tue, 10 Mar 2020 09:29:24 +0000
Message-ID: <82229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82229
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When following the suggestion to add ``pkgs.python3Packages.seabreeze.udev`` to ``services.udev.packages``, the file ``10-oceanoptics.rules`` is not added to ``/etc/udev/rules.d``.

This seems to have to do with the ``udev`` secondary output; putting the rule into the main output (and using ``pkgs.python3Packages.seabreeze`` instead of ``pkgs.python3Packages.seabreeze.udev`` in ``configuration.nix``) fixes the issue.

Also I am not sure why the rules were in the ``lib`` folder of the output, ``etc`` seems like a better place.

Proposed patch:

```
diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
index 8555c024c76..e618bb4d739 100644
--- a/pkgs/development/python-modules/seabreeze/default.nix
+++ b/pkgs/development/python-modules/seabreeze/default.nix
@@ -6,8 +6,9 @@
 }:
 
 ## Usage
-# In NixOS, simply add the `udev` multiple output to services.udev.packages:
-#   services.udev.packages = [ pkgs.python3Packages.seabreeze.udev ];
+# In NixOS, add the package to services.udev.packages for non-root plugdev 
+# users to get device access  permission:
+#   services.udev.packages = [ pkgs.python3Packages.seabreeze ];
 
 buildPythonPackage rec {
   pname = "seabreeze";
@@ -20,11 +21,9 @@ buildPythonPackage rec {
     sha256 = "0bc2s9ic77gz9m40w89snixphxlzib60xa4f49n4zasjrddfz1l8";
   };
 
-  outputs = [ "out" "udev" ];
-
   postInstall = ''
-    mkdir -p $udev/lib/udev/rules.d
-    cp misc/10-oceanoptics.rules $udev/lib/udev/rules.d/10-oceanoptics.rules
+    mkdir -p $out/etc/udev/rules.d
+    cp misc/10-oceanoptics.rules $out/etc/udev/rules.d/10-oceanoptics.rules
   '';
 
   # underlying c libraries are tested and fail
```

@sjmackenzie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82229
