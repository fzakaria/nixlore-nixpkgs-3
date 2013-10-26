From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 26 Oct 2013 04:16:21 +0000
Message-ID: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Xubuntu 13.10.

I have many Apt packages installed, which work fine.
I installed a few Nix packages before, and they are fine.

Now, I install virt-manager Nix package. It downloads, builds, and installs with no errors. However, when I run "virt-manager" from terminal, I get a window with an error message (pasted below).

It seems that the GConf / D-Bus inside Nix store can't talk to the one outside the Nix store.

In the ["virt-manager" Nix code](https://github.com/NixOS/nixpkgs/blob/9653d9bbbd3b3744683a78e8e822e70f61fab2e0/pkgs/applications/virtualization/virt-manager/default.nix), the following wiki page is linked:
http://nixos.org/wiki/Solve_GConf_errors_when_running_GNOME_applications
However, the audience of this wiki page seems to be NixOS users, not Nix on other Linux distros.

Anyone familiar with this issue?
Can we fix the package? Looking at the package code, I see an attempt to depend on a "gconf" package, but commented out.

Comment 3 in this thread says to look at user mismatch: https://bugs.launchpad.net/ubuntu/+source/gconf/+bug/336660

This issue seems related:
https://bugzilla.redhat.com/show_bug.cgi?id=598200
## Error Paste:

> Error starting Virtual Machine Manager: Failed to contact configuration server; the > most common cause is a missing or misconfigured D-Bus session bus daemon. > See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: > GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method "GetIOR" with > signature "" on interface "org.gnome.GConf" doesn't exist
> )
>
> Traceback (most recent call last):
>   File "/nix/store/nw68ny9jdc1knixs9yix2iwpxv11mpm8-virt-manager-0.9.1/share/virt-manager/virt-manager.py", line 383, in <module>
>     main()
>   File "/nix/store/nw68ny9jdc1knixs9yix2iwpxv11mpm8-virt-manager-0.9.1/share/virt-manager/virt-manager.py", line 315, in main
>     config = virtManager.config.vmmConfig(appname, appversion, glade_dir)
>   File "/nix/store/nw68ny9jdc1knixs9yix2iwpxv11mpm8-virt-manager-0.9.1/share/virt-manager/virtManager/config.py", line 98, in **init**
>     self.conf.add_dir(self.conf_dir, gconf.CLIENT_PRELOAD_NONE)
> GError: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method "GetIOR" with signature "" on interface "org.gnome.GConf" doesn't exist
> )

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1119
