From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Sat, 11 Feb 2017 09:23:50 +0000
Message-ID: <22304.c279132242@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-279132242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFTR, some of this bunch of lines from journalctl seem fishy:
```
kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
systemd-modules-load[509]: Inserted module 'nvidia_uvm'
systemd-udevd[591]: Process '/nix/store/b3hnjqy2py1hbh364i6jj6jmh9ajm79l-bash-4.4-p5/bin/bash -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'' failed with exit code 1.
kernel: nvidia-modeset: Allocated GPU:0 (GPU-4e7b3168-e136-eb9b-a86c-613b8e52234e) @ PCI:0000:01:00.0
nvidia-persistenced[3690]: Failed to create directory /var/run/nvidia-persistenced: Permission denied
nvidia-persistenced[3690]: Unable to access /var/run/nvidia-persistenced: No such file or directory
nvidia-persistenced[3690]: Shutdown (3690)
nvidia-settings[3713]: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
xsession[1274]: ERROR: nvidia-settings could not find the registry key file. This file
xsession[1274]:        /usr/share/nvidia/nvidia-application-profiles-375.26-key-documentati
xsession[1274]:        /usr/share/nvidia/nvidia-application-profiles-key-documentation. The
nvidia-settings[3713]: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
nvidia-settings[3713]: Allocating size to CtkWindow 0xb462a0 without calling gtk_widget_get_preferred_width/height(). How does the code know the size to allocate?
nvidia-settings[4815]: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
xsession[1274]: ERROR: nvidia-settings could not find the registry key file. This file
xsession[1274]:        /usr/share/nvidia/nvidia-application-profiles-375.26-key-documentati
xsession[1274]:        /usr/share/nvidia/nvidia-application-profiles-key-documentation. The
nvidia-settings[4815]: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
nvidia-settings[4815]: Allocating size to CtkWindow 0x24922a0 without calling gtk_widget_get_preferred_width/height(). How does the code know the size to allocate?

```
