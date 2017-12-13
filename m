From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson should set install dir flags
Date: Wed, 13 Dec 2017 17:24:56 +0000
Message-ID: <32636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32636
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
To prevent issues like [GNOME/polari!15](https://gitlab.gnome.org/GNOME/polari/merge_requests/15), meson setup hook should define install directories just like stdenv

https://github.com/NixOS/nixpkgs/blob/fc96261aa921b1cc8e0e653a376ba135237434ef/pkgs/build-support/setup-hooks/multiple-outputs.sh#L69-L76

and cmake do

https://github.com/NixOS/nixpkgs/blob/fc96261aa921b1cc8e0e653a376ba135237434ef/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L46-L48

Unfortunately, simple patch like the following will not work

```diff
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -8,6 +8,16 @@
     # Build release by default.
     mesonFlags="--buildtype=${mesonBuildType:-release} $mesonFlags"
 
+    mesonFlags="\
+        --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
+        --bindir=${!outputBin}/bin --sbindir=${!outputBin}/sbin \
+        --includedir=${!outputInclude}/include \
+        --datadir=${!outputInclude}/share \
+        --mandir=${!outputMan}/share/man --infodir=${!outputInfo}/share/info \
+        --localedir=${!outputLib}/share/locale \
+        $mesonFlags"
+
+
     echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
```

Meson does not like it very much when the directories are not descendants of prefix

> The value of the 'includedir' option is '/nix/store/qpb77b5wj6dkg9rrc3dj4wnxlz8q971m-json-glib-1.4.2-dev/include' which must be a subdir of the prefix '/nix/store/vcdxyfydagll2p7zwp2s2gwdxd64gd0v-json-glib-1.4.2'.


See also https://github.com/mesonbuild/meson/issues/2561

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32636
