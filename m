From: "David Asabina" <vid@bina.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screenkey: 0.2 -> 0.9
Date: Mon, 12 Feb 2018 15:09:24 +0000
Message-ID: <34898.patch.250cd4b8f6fb@nixpkgs.nixlore.dev>
In-Reply-To: <34898@nixpkgs.nixlore.dev>
References: <34898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34898/commits/250cd4b8f6fb480de59d640e0e4f418afb19bd17
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed from scs3jb/screenkey to wavexx/screenkey since scs3jb has been
stale since 2010, meanwhile wavexx's fork has been under development
until 2016.

Based on https://packages.deban.org/wheezy/all/gnome-icon-theme/filelist
I figured that providing a similar hierarchy may make the icon "findable".

Eventually, it became clear from the freedesktop icon-theme-spec that
the XDG_DATA_DIRS variable was second in line for dictating the user's
icon theme. Hence, the iconPkg is stored as hicolor (the fallback theme)
inside a path that is prefixed to XDG_DATA_DIRS.
---
 pkgs/top-level/python-packages.nix | 43 +++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44a270b4db1e..34440dd77755 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18788,33 +18788,46 @@ EOF
   };
 
   screenkey = buildPythonPackage rec {
-    version = "0.2-b3634a2c6eb6d6936c3b2c1ef5078bf3a84c40c6";
+    rev = "c6d240a676d7a4df284e0010d0698e1f9c5fd44e";
+    version = "0.9-${rev}";
     name = "screenkey-${version}";
 
-    propagatedBuildInputs = with self; [ pygtk distutils_extra xlib pkgs.xorg.xmodmap ];
+    disabled = !isPy27; # error: invalid command 'bdist_wheel'
 
-    preConfigure = ''
+    propagatedBuildInputs = with self; with pkgs; [
+      intltool tango-icon-theme (with xorg; [libX11 libXtst xmodmap]) # from pkgs
+      distutils_extra pygtk setuptools xlib # from self
+    ];
+
+    preConfigure = with pkgs; ''
       substituteInPlace setup.py --replace "/usr/share" "./share"
 
-      # disable the feature that binds a shortcut to turning on/off
-      # screenkey. This is because keybinder is not packages in Nix as
-      # of today.
-      substituteInPlace Screenkey/screenkey.py \
-        --replace "import keybinder" "" \
-        --replace "        keybinder.bind(self.options['hotkey'], self.hotkey_cb, show_item)" ""
+      substituteInPlace Screenkey/xlib.py \
+        --replace "libX11.so.6" "${xorg.libX11}/lib/libX11.so.6"
+      substituteInPlace Screenkey/xlib.py \
+        --replace "libXtst.so.6" "${xorg.libXtst}/lib/libXtst.so.6"
+    '';
+
+    iconPkg = pkgs.tango-icon-theme;
+
+    preFixup = ''
+      $(mkdir -p $out/share/icons/hicolor; cd ${iconPkg}/share/icons/Tango; cp -R . $out/share/icons/hicolor)
+      wrapProgram $out/bin/screenkey \
+        --unset XMODIFIERS \
+        --prefix XDG_DATA_DIRS : "$out/share"
     '';
 
     src = pkgs.fetchgit {
-        url = https://github.com/scs3jb/screenkey.git;
-        rev = "b3634a2c6eb6d6936c3b2c1ef5078bf3a84c40c6";
-        sha256 = "1535mpm5x6v85d4ghxhdiianhjrsz280dwvs61ss0yyjx4kivx3s";
+      inherit rev;
+      url = https://github.com/wavexx/screenkey.git;
+      sha256 = "14g7fiv9n7m03djwz1pp5034pffi87ssvss9bc1q8vq0ksn23vrw";
     };
 
     meta = {
-      homepage = https://github.com/scs3jb/screenkey;
-      description = "A screencast tool to show your keys";
+      homepage = https://github.com/wavexx/screenkey;
+      description = "A screencast tool to display your keys";
       license = licenses.gpl3Plus;
-      maintainers = with maintainers; [ ];
+      maintainers = with maintainers; [ vidbina ];
       platforms = platforms.linux;
     };
   };
