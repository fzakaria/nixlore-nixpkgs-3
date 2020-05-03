From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sun, 03 May 2020 14:47:57 +0000
Message-ID: <72715.c623121388@nixpkgs.nixlore.dev>
In-Reply-To: <72715@nixpkgs.nixlore.dev>
References: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715#issuecomment-623121388
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your answare.

> @masipcat Few things I noticed:
>
>     1. These are the default phases so you can remove them:
>
>
> ```nix
>   configurePhase = "meson build --prefix=$out";
>   buildPhase = "ninja -C build";
>   installPhase = "ninja -C build install";
> ```
If I remove these lines I get this error (and I'm not sure how to fix it...):
```
building '/nix/store/j79ssqaiz92vknwdvdhz8rc0ajrybg0b-phoc-master.drv'...
unpacking sources
unpacking source archive /nix/store/dv7b2izhzxfn3m1wvsnammm4fj6q3j1n-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/8r374n17j0nl10ibjw96f6vqm3kn8739-phoc-master
CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.
```
>     2. I could not build phoc on account of it not being able to find wlroots but I would guess the `gschemas.compiled` file is not generated. Maybe try adding
>
>
> ```
>   postInstall = ''
>     glib-compile-schemas "$out"/share/glib-2.0/schemas
>   '';
> ```
This fixed the `Settings schema 'sm.puri.phoc' is not installed` :)

In the meantime, I configured `passthru.providedSessions` in the phosh package and done some hacks so I can set `phosh` as the defaultSession for the lightdm, but after log in, the screen goes black (just the mouse cursor). Looking at `journalctl` I see:
```
May 03 16:12:29 nixos systemd[1]: Started Network Manager Wait Online.
May 03 16:12:29 nixos systemd[1]: Reached target Network is Online.
May 03 16:12:29 nixos systemd[1]: Started Name Service Cache Daemon.
May 03 16:12:29 nixos systemd-logind[768]: New seat seat0.
May 03 16:12:29 nixos systemd-logind[768]: Watching system buttons on /dev/input/event2 (Power Button)
May 03 16:12:29 nixos systemd-logind[768]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
May 03 16:12:29 nixos systemd[1]: Started Login Service.
May 03 16:12:29 nixos systemd[1]: Reached target Multi-User System.
May 03 16:12:29 nixos systemd[1]: Starting X11 Server...
May 03 16:12:29 nixos systemd[1]: Started X11 Server.
May 03 16:12:29 nixos systemd[1]: Reached target Graphical Interface.
May 03 16:12:29 nixos systemd[1]: Startup finished in 2.698s (kernel) + 5.007s (userspace) = 7.705s.
May 03 16:12:31 nixos systemd[1]: Created slice user-78.slice.
May 03 16:12:31 nixos systemd[1]: Starting User Runtime Directory /run/user/78...
May 03 16:12:31 nixos systemd-logind[768]: New session c1 of user lightdm.
May 03 16:12:31 nixos systemd[1]: Started User Runtime Directory /run/user/78.
May 03 16:12:31 nixos systemd[1]: Starting User Manager for UID 78...
May 03 16:12:31 nixos systemd[860]: pam_unix(systemd-user:session): session opened for user lightdm by (uid=0)
May 03 16:12:31 nixos systemd[860]: Reached target Paths.
May 03 16:12:31 nixos systemd[860]: Reached target Timers.
May 03 16:12:31 nixos systemd[860]: Listening on Multimedia System.
May 03 16:12:31 nixos systemd[860]: Listening on Sound System.
May 03 16:12:31 nixos systemd[860]: Reached target Sockets.
May 03 16:12:31 nixos systemd[860]: Reached target Basic System.
May 03 16:12:31 nixos systemd[1]: Started User Manager for UID 78.
May 03 16:12:31 nixos systemd[1]: Started Session c1 of user lightdm.
May 03 16:12:31 nixos systemd[860]: Reached target Main User Target.
May 03 16:12:31 nixos systemd[860]: Startup finished in 198ms.
May 03 16:12:31 nixos dbus-daemon[871]: [session uid=78 pid=869] Activating service name='org.a11y.Bus' requested by ':1.0' (uid=78 pid=865 comm="/nix/store/6wgpgdmjnh8cl7k8zbhv1k7m08x4jv1z-lightd" label="kernel")
May 03 16:12:31 nixos dbus-daemon[871]: [session uid=78 pid=869] Successfully activated service 'org.a11y.Bus'
May 03 16:12:33 nixos org.a11y.Bus[871]: dbus-daemon[878]: Activating service name='org.a11y.atspi.Registry' requested by ':1.0' (uid=78 pid=865 comm="/nix/store/6wgpgdmjnh8cl7k8zbhv1k7m08x4jv1z-lightd" label="kernel")
May 03 16:12:33 nixos org.a11y.Bus[871]: dbus-daemon[878]: Successfully activated service 'org.a11y.atspi.Registry'
May 03 16:12:33 nixos org.a11y.Bus[871]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
May 03 16:12:38 nixos lightdm[887]: gkr-pam: unable to locate daemon control file
May 03 16:12:38 nixos lightdm[887]: pam_unix(lightdm:session): session opened for user jordi by (uid=0)
May 03 16:12:38 nixos systemd[1]: Created slice user-1000.slice.
May 03 16:12:38 nixos systemd[1]: Starting User Runtime Directory /run/user/1000...
May 03 16:12:38 nixos systemd-logind[768]: New session 2 of user jordi.
May 03 16:12:38 nixos systemd[1]: Started User Runtime Directory /run/user/1000.
May 03 16:12:38 nixos systemd[1]: Starting User Manager for UID 1000...
May 03 16:12:38 nixos systemd[898]: pam_unix(systemd-user:session): session opened for user jordi by (uid=0)
May 03 16:12:38 nixos systemd[898]: Reached target Paths.
May 03 16:12:38 nixos systemd[898]: Reached target Timers.
May 03 16:12:38 nixos systemd[898]: Listening on Multimedia System.
May 03 16:12:38 nixos systemd[898]: Listening on Sound System.
May 03 16:12:38 nixos systemd[898]: Reached target Sockets.
May 03 16:12:38 nixos systemd[898]: Reached target Basic System.
May 03 16:12:38 nixos systemd[1]: Started User Manager for UID 1000.
May 03 16:12:38 nixos systemd[1]: Started Session 2 of user jordi.
May 03 16:12:38 nixos systemd[898]: Reached target Main User Target.
May 03 16:12:38 nixos systemd[898]: Startup finished in 111ms.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 856 (lightdm) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 865 (.lightdm-gtk-gr) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 870 (dbus-launch) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 871 (dbus-daemon) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 873 (.at-spi-bus-lau) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 878 (dbus-daemon) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: session-c1.scope: Killing process 890 (at-spi2-registr) with signal SIGTERM.
May 03 16:12:38 nixos systemd[1]: Stopping Session c1 of user lightdm.
May 03 16:12:38 nixos systemd[1]: NetworkManager-dispatcher.service: Succeeded.
May 03 16:12:38 nixos xsession[908]: /nix/store/xlywn24f3hs3f7izn4mblmzdbbipybax-xrdb-1.2.0/bin/xrdb: Can't open display ''
May 03 16:12:39 nixos systemd[898]: Reached target Current graphical user session.
May 03 16:12:39 nixos .gnome-session-[925]: Could not make bus activated clients aware of XDG_CURRENT_DESKTOP=GNOME environment variable: Could not connect: Connection refused
May 03 16:12:39 nixos xsession[908]: pci id for fd 9: 1234:1111, driver (null)
May 03 16:12:40 nixos .gnome-session-[947]: Could not make bus activated clients aware of XDG_CURRENT_DESKTOP=GNOME environment variable: Could not connect: Connection refused
May 03 16:12:40 nixos gnome-session[947]: gnome-session-binary[947]: WARNING: Could not make bus activated clients aware of XDG_MENU_PREFIX=gnome- environment variable: Could not connect: Connection refused
May 03 16:12:40 nixos gnome-session-binary[947]: WARNING: Could not make bus activated clients aware of XDG_MENU_PREFIX=gnome- environment variable: Could not connect: Connection refused
May 03 16:12:40 nixos gnome-session[947]: gnome-session-binary[947]: WARNING: Lost name on bus: org.gnome.SessionManager
May 03 16:12:40 nixos gnome-session-binary[947]: WARNING: Lost name on bus: org.gnome.SessionManager
May 03 16:12:40 nixos gnome-session-f[968]: Cannot open display: 
May 03 16:12:41 nixos systemd[1]: session-c1.scope: Succeeded.
May 03 16:12:41 nixos systemd[1]: Stopped Session c1 of user lightdm.
May 03 16:12:41 nixos systemd-logind[768]: Removed session c1.
```
Do you have any clue on what's happening and how to fix it? Here is the configuration.nix + derivations [config-deriv.zip](https://github.com/NixOS/nixpkgs/files/4570779/config-deriv.zip). You can test it running `nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./vm-configuration.nix` to reproduce this behavior.
