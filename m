From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Sat, 04 Apr 2020 19:03:59 +0000
Message-ID: <83492.c609074697@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-609074697
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 430.107 on 4.19 should also work... but I currently don't have a Linux machine with Nvidia.

Well, I tried, but, sadly, it is not working.

`jouranalctl -xe | grep nvidia`

gives me:

```
Apr 04 20:55:23 laptop kernel: nvidia 0000:01:00.0: enabling device (0000 -> 0003)
Apr 04 20:55:23 laptop kernel: nvidia 0000:01:00.0: vgaarb: changed VGA decodes: olddecodes=io+mem,decodes=none:owns=none
Apr 04 20:55:23 laptop kernel: [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor 1
Apr 04 20:55:08 laptop systemd-modules-load[613]: Failed to find module 'nvidia-uvm'
Apr 04 20:55:12 laptop systemd-modules-load[613]: Inserted module 'nvidia'
Apr 04 20:55:12 laptop systemd-modules-load[613]: Failed to find module 'nvidia_modeset'
Apr 04 20:55:12 laptop systemd-modules-load[613]: Failed to find module 'nvidia_drm'
Apr 04 20:55:12 laptop systemd-udevd[645]: nvidia: Process '/nix/store/9si14qjcz8072c0v42zbkglq08s2cg04-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
Apr 04 20:55:57 laptop kernel: caller _nv013519rm+0x57/0xa0 [nvidia] mapping multiple BARs
```

and

`glxinfo`

gives me:

```
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```

**EDIT: Additional Information**

I am using `nixos-18.03` channel and running kernel `4.19.114`.

**EDIT: Working informations if `nixos-19.09` channel**

Only by changing the channel to nixos 19.09 and not changing anything else in my configuration, I get a working system.

`jouranalctl -xe | grep nvidia`

gives me:

```
Apr 05 11:30:39 laptop kernel: nvidia 0000:01:00.0: enabling device (0000 -> 0003)
Apr 05 11:30:39 laptop kernel: nvidia 0000:01:00.0: vgaarb: changed VGA decodes: olddecodes=io+mem,decodes=none:owns=none
Apr 05 11:30:39 laptop kernel: [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor 1
Apr 05 11:30:19 laptop systemd-udevd[595]: /nix/store/1mw9ckdp26hpdflfrbqv80iz3n4ikfwz-udev-rules/99-local.rules:17 Invalid value "/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'" for RUN (char 101: invalid substitution type), ignoring, but please fix it.
Apr 05 11:30:19 laptop systemd-udevd[595]: /nix/store/1mw9ckdp26hpdflfrbqv80iz3n4ikfwz-udev-rules/99-local.rules:18 Invalid value "/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-modeset c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 254'" for RUN (char 106: invalid substitution type), ignoring, but please fix it.
Apr 05 11:30:19 laptop systemd-udevd[595]: /nix/store/1mw9ckdp26hpdflfrbqv80iz3n4ikfwz-udev-rules/99-local.rules:19 Invalid value "/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia%n c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) %n'" for RUN (char 100: invalid substitution type), ignoring, but please fix it.
Apr 05 11:30:19 laptop systemd-udevd[595]: /nix/store/1mw9ckdp26hpdflfrbqv80iz3n4ikfwz-udev-rules/99-local.rules:20 Invalid value "/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'" for RUN (char 102: invalid substitution type), ignoring, but please fix it.
Apr 05 11:30:23 laptop systemd-modules-load[587]: Failed to find module 'nvidia-uvm'
Apr 05 11:30:26 laptop systemd-modules-load[587]: Inserted module 'nvidia'
Apr 05 11:30:26 laptop systemd-modules-load[587]: Failed to find module 'nvidia_modeset'
Apr 05 11:30:26 laptop systemd-modules-load[587]: Failed to find module 'nvidia_drm'
Apr 05 11:30:26 laptop systemd-udevd[613]: nvidia: Process '/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
Apr 05 11:31:09 laptop kernel: caller _nv013519rm+0x57/0xa0 [nvidia] mapping multiple BARs
```

However this time `uname -r` shows me a running kernel version `4.19.113`.
