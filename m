From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 01 Jun 2020 13:27:40 +0000
Message-ID: <88767.rc433232844@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429635041@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429635041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433232844
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    libdrm.dev
> +    libxkbcommon
> +    libinput
> +    glib
> +    gtk3
> +    gnome3.gnome-desktop
> +    gnome3.mutter

Without `mutter` fails with this error:
```
Jun 01 13:25:34 nixos .gnome-shell-wr[956]: ../clutter/clutter/clutter-actor.c:10548: The clutter_actor_set_allocation() function can only be called from within the implementation of the ClutterActor::allocate() virtual function.
Jun 01 13:25:35 nixos gdm-password][1243]: gkr-pam: unable to locate daemon control file
Jun 01 13:25:35 nixos gdm-password][1243]: gkr-pam: stashed password to try later in open session
Jun 01 13:25:35 nixos gdm-password][1243]: pam_unix(gdm-password:session): session opened for user jordi by (uid=0)
Jun 01 13:25:35 nixos systemd[1]: Started Session 7 of user jordi.
Jun 01 13:25:35 nixos systemd-logind[673]: New session 7 of user jordi.
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: module_instances: assertion 'funcs != NULL && "instances"' failed
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: module_instances: assertion 'funcs != NULL && "instances"' failed
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: lookup_login_keyring: assertion 'GCK_IS_SESSION (session)' failed
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: create_credential: assertion 'GCK_IS_SESSION (session)' failed
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: egg_error_message: assertion 'error' failed
Jun 01 13:25:35 nixos gnome-keyring-daemon[1234]: couldn't create login credential: (unknown)
Jun 01 13:25:35 nixos gdm-password][1243]: gkr-pam: the password for the login keyring was invalid.
Jun 01 13:25:35 nixos kernel: rfkill: input handler enabled
Jun 01 13:25:35 nixos /nix/store/k4rhsv9ixqqvgvcn0zigsxnr042x6m1x-gdm-3.34.1/libexec/gdm-wayland-session[1268]: No schemas installed
Jun 01 13:25:36 nixos /nix/store/k4rhsv9ixqqvgvcn0zigsxnr042x6m1x-gdm-3.34.1/libexec/gdm-wayland-session[1250]: pci id for fd 9: 1234:1111, driver (null)
Jun 01 13:25:36 nixos .phoc-wrapped[1250]: Settings schema 'org.gnome.mutter.keybindings' is not installed
Jun 01 13:25:36 nixos kernel: traps: .phoc-wrapped[1250] trap int3 ip:7efc7ce11405 sp:7fff6c988440 error:0 in libglib-2.0.so.0.6400.1[7efc7cdd7000+81000]
Jun 01 13:25:36 nixos systemd[1]: Started Process Core Dump (PID 1273/UID 0).
Jun 01 13:25:36 nixos gdm-password][1243]: pam_unix(gdm-password:session): session closed for user jordi
Jun 01 13:25:36 nixos .gnome-shell-wr[956]: Failed to set hardware cursor (drmModeSetCursor failed: No such device or address), using OpenGL from now on
Jun 01 13:25:36 nixos gdm[837]: GdmDisplay: Session never registered, failing
Jun 01 13:25:36 nixos kernel: rfkill: input handler disabled
Jun 01 13:25:37 nixos systemd[1]: session-7.scope: Succeeded.
Jun 01 13:25:37 nixos systemd-logind[673]: Session 7 logged out. Waiting for processes to exit.
Jun 01 13:25:37 nixos systemd-logind[673]: Removed session 7.
Jun 01 13:25:37 nixos systemd-coredump[1274]: Process 1250 (.phoc-wrapped) of user 1000 dumped core.
Jun 01 13:25:37 nixos systemd[1]: systemd-coredump@2-1273-0.service: Succeeded.
Jun 01 13:25:37 nixos gnome-shell[1282]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jun 01 13:25:37 nixos gnome-shell[1282]: > Warning:          Unsupported maximum keycode 569, clipping.
Jun 01 13:25:37 nixos gnome-shell[1282]: >                   X11 cannot support keycodes above 255.
Jun 01 13:25:37 nixos gnome-shell[1282]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
Jun 01 13:25:37 nixos gnome-shell[1282]: >                   X11 cannot support keycodes above 255.
Jun 01 13:25:37 nixos gnome-shell[1282]: >                   This warning only shows for the first high keycode.
Jun 01 13:25:37 nixos gnome-shell[1282]: Errors from xkbcomp are not fatal to the X server
```
