From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers/scripts/update.nix: various fixes and clean-ups
Date: Wed, 13 May 2020 10:11:32 +0000
Message-ID: <87731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `packagesWith` function expected an attrSet but `packagesWithUpdateScript` could be passing it a derivation or a list when the attribute path supplied by user through the `--argstr path` argument pointed to one. It only worked because derivations are also attrSets and contain their outputs as attributes, and did not work for lists at all.

Additionally, the improper handling would cause the `src` attribute to be built in some rare cases (`mkYarnPackage` seems to trigger this).

Rewriting the `packagesWith` function to be inductive with a derivation as a base case and attrSets and lists as inductive steps is much cleaner and also fixes the unnecessary build.

#### How to test this

Apply the following patch:

```patch
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -27,6 +27,25 @@ lib.makeScope pkgs.newScope (self: with self; {
 
 #### Core (http://ftp.acc.umu.se/pub/GNOME/core/)
 
+  updateableBadSrc = pkgs.mkYarnPackage {
+    name = "test";
+    src = pkgs.fetchgit {
+      url = "https://example.com";
+      rev = "test";
+      sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
+    };
+  };
+
+  updateableList = [
+    adwaita-icon-theme
+  ];
+
+  updateableAttrs = {
+    inherit adwaita-icon-theme;
+  };
+
+  nonUpdateable = 4;
+
   adwaita-icon-theme = callPackage ./core/adwaita-icon-theme { };
 
   baobab = callPackage ./core/baobab { };
```

and run:

```ShellSession
nix-shell maintainers/scripts/update.nix --argstr path gnome3.updateableBadSrc
nix-shell maintainers/scripts/update.nix --argstr path gnome3.updateableList
nix-shell maintainers/scripts/update.nix --argstr path gnome3.updateableAttrs
nix-shell maintainers/scripts/update.nix --argstr path gnome3.nonUpdateable
```

None of these should fail or try to download their sources.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87731
base-commit: a1f68b7f938bb7fa9e56a6e93f03a83089f363b9
