From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell browser integration needs native host connector
Date: Tue, 23 Jan 2018 05:27:00 +0000
Message-ID: <26981.c359680448@nixpkgs.nixlore.dev>
In-Reply-To: <26981@nixpkgs.nixlore.dev>
References: <26981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26981#issuecomment-359680448
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this error too. I was able to get a little further by symlinking:
```bash
ln -s ~/.nix-profile/usr/lib64/mozilla/native-messaging-hosts ~/.mozilla
```
However, now the web site says, "An unexpected error occurred". When I try to run the connector directly, I get:
```bash
$ ~/.nix-profile/usr/bin/chrome-gnome-shell 
[26341] Uncaught exception of type <class 'GLib.Error'> occured
  File "/nix/store/8mzhd5ak2mqqfrj8wdxpvxz4fvn1bi50-chrome-gnome-shell/usr/bin/.chrome-gnome-shell-wrapped", line 568, in <module>
    app = ChromeGNOMEShell(run_as_service)
  File "/nix/store/8mzhd5ak2mqqfrj8wdxpvxz4fvn1bi50-chrome-gnome-shell/usr/bin/.chrome-gnome-shell-wrapped", line 73, in __init__
    self.register()
[26341] Exception: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.ChromeGnomeShell was not provided by any .service files (2)
```
There is an appropriate `.service` file:
```bash
$ ls -l ~/.nix-profile/usr/share/dbus-1/services/
total 4
-r--r--r-- 1 root root 166 Dec 31  1969 org.gnome.ChromeGnomeShell.service
```
but presumably it's not on the right source path. I tried patching the derivation to put the build products directly in the store directory instead of in a `usr/` subdirectory:
```diff
diff --git a/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix b/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix
index bda356cf4c3..f2180e9a5f6 100644
--- a/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix
@@ -14,14 +14,14 @@ name="chrome-gnome-shell";
  preConfigure = ''
    mkdir build usr etc
    cd build
-   ${cmake}/bin/cmake -DCMAKE_INSTALL_PREFIX=$out/usr -DBUILD_EXTENSION=OFF ../
+   ${cmake}/bin/cmake -DCMAKE_INSTALL_PREFIX=$out -DBUILD_EXTENSION=OFF ../
    substituteInPlace cmake_install.cmake --replace "/etc" "$out/etc"
  '';
 
  postInstall = ''
     rm $out/etc/opt/chrome/policies/managed/chrome-gnome-shell.json
     rm $out/etc/chromium/policies/managed/chrome-gnome-shell.json
-    wrapProgram $out/usr/bin/chrome-gnome-shell \
+    wrapProgram $out/bin/chrome-gnome-shell \
       --prefix PATH : '"${dbus}/bin"' \
       --prefix PATH : '"${gnome3.gnome_shell}/bin"' \
       --prefix PYTHONPATH : "$PYTHONPATH"
```
but that didn't solve it.

BTW, I noticed (from using `strace`) that Firefox tries to open `/usr/lib/mozilla/native-messaging-hosts/org.gnome.chrome_gnome_shell.json` so maybe the extension needs tweaking for NixOS.
