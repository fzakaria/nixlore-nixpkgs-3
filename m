From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Wed, 13 Mar 2019 13:58:17 +0000
Message-ID: <50254.c472432604@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-472432604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Ondřej’s help, I have [determined](https://gitlab.gnome.org/GNOME/gvfs/issues/370#note_459026) that it is indeed our packaging issue.

Unlike `glib`’s setup hook

https://github.com/NixOS/nixpkgs/blob/0139c4ba2bb2e987da7811558765cf774151d132/pkgs/development/libraries/glib/setup-hook.sh#L23

`wrapGAppsHook` does not include package’s own `GIO_EXTRA_MODULES`:

https://github.com/NixOS/nixpkgs/blob/0139c4ba2bb2e987da7811558765cf774151d132/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L5

It probably should:
```patch
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
@@ -30,6 +30,10 @@ wrapGAppsHook() {
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$prefix/share")
   fi
 
+  if [ -d "$prefix/lib/gio/modules" ] && [ -n "$(ls -A $prefix/lib/gio/modules)" ] ; then
+    gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$prefix/lib/gio/modules")
+  fi
+
   for v in $wrapPrefixVariables GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
     eval local dummy="\$$v"
     gappsWrapperArgs+=(--prefix $v : "$dummy")
```
If you want to fix it locally with minimum rebuilds before a proper fix is merged
Change the gvfs derivation in your nixpkgs clone:
```patch
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -58,6 +58,10 @@ in stdenv.mkDerivation rec {
   doCheck = false; # fails with "ModuleNotFoundError: No module named 'gi'"
   doInstallCheck = doCheck;
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$out/lib/gio/modules")
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
```
Or merge the following into your `configuration.nix`:
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      gnome3 = super.gnome3.overrideScope' (gself: gsuper: {
        gvfs = gsuper.gvfs.overrideAttrs (attrs: {
          preFixup = ''
            gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$out/lib/gio/modules")
          '';
        });
      });
    })
  ];
}
```
