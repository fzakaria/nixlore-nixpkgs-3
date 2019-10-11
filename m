From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 21:42:59 +0000
Message-ID: <70357.c541233956@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541233956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what display-manager.service logs around the end:

```
Oct 11 23:32:28 kaiser gdm[1148]: GDM finished, cleaning up...
Oct 11 23:32:28 kaiser gdm[1148]: GdmSession: Closing session
Oct 11 23:32:28 kaiser systemd[1]: Stopping X11 Server...
Oct 11 23:32:28 kaiser gdm[1148]: GdmSession: Stopping all conversations
Oct 11 23:32:28 kaiser gdm[1148]: GdmSessionWorkerJob: Stopping job pid:1533
Oct 11 23:32:28 kaiser gdm[1148]: GdmCommon: sending signal 15 to process 1533
Oct 11 23:32:28 kaiser gdm[1148]: GdmSessionWorkerJob: Waiting on process 1533
Oct 11 23:32:28 kaiser gdm[1148]: GdmCommon: process (pid:1533) done (status:0)
Oct 11 23:32:28 kaiser gdm[1148]: GdmSessionWorkerJob: SessionWorkerJob died
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: unmanage display
Oct 11 23:32:28 kaiser gdm[1148]: GdmLocalDisplayFactory: display status changed: 0
Oct 11 23:32:28 kaiser gdm[1148]: GdmLocalDisplayFactory: display status changed: 4
Oct 11 23:32:28 kaiser gdm[1148]: GdmLocalDisplayFactory: enumerating seats from logind
Oct 11 23:32:28 kaiser gdm[1148]: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
Oct 11 23:32:28 kaiser gdm[1148]: GdmLocalDisplayFactory: Adding display on seat seat0
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: id: (null)
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: seat id: (null)
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: session class: greeter
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: initial: no
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: allow timed login: yes
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: local: yes
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: session type: wayland
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: seat id: seat0
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: initial: yes
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/8272832 to store
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/8272832
Oct 11 23:32:28 kaiser gdm[1148]: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/8272832
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: Checking kernel command buffer initrd=\efi\nixos\zp8y238bcp6skg8vxy8ipczy8s8gaisf-initrd-linux-5.3.5-initrd.efi systemConfig=/nix/store/6rbik5fqnbmysc23qa4hmk36avap89aq-nixos-system-kaiser-20.03.git.3b33c63 init=/nix/store/6rbik5fqnbmysc23qa4hmk36avap89aq-nixos-system-kaiser-20.03.git.3b33c63/init boot.shell_on_fail kvm-intel splash loglevel=4
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
Oct 11 23:32:29 kaiser gdm[1148]: doing initial setup? no
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: prepare display
Oct 11 23:32:29 kaiser gdm[1148]: GdmLocalDisplayFactory: display status changed: 1
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: finish display
Oct 11 23:32:29 kaiser gdm[1148]: GLib: g_hash_table_foreach: assertion 'version == hash_table->version' failed
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplayStore: Clearing display store
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplayStore: Unreffing display: 0x7e3bc0
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: Disposing display
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/8272832
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplayStore: Unreffing display: 0x7e3ad0
Oct 11 23:32:29 kaiser systemd[1]: display-manager.service: Succeeded.
Oct 11 23:32:29 kaiser systemd[1]: Stopped X11 Server.
```
