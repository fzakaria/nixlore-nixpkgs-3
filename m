From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Mon, 02 Dec 2019 05:02:46 +0000
Message-ID: <73804.c560231477@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-560231477
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai does this server have error messages like the following in the journal:

~~~
Dec 01 21:01:32 grr systemd-udevd[499500]: card2: Process '/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia2 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 2'' failed with exit code 1.
Dec 01 21:01:32 grr systemd-udevd[499468]: card1: Process '/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia1 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 1'' failed with exit code 1.
Dec 01 21:01:32 grr systemd-udevd[499505]: Using default interface naming scheme 'v243'.
Dec 01 21:01:32 grr systemd-udevd[499502]: Using default interface naming scheme 'v243'.
Dec 01 21:01:32 grr systemd-udevd[3360]: /nix/store/bgrghq0nlszbdc10k960syicnis118lc-udev-rules/99-local.rules:36 Invalid value "/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc>
Dec 01 21:01:32 grr systemd-udevd[3360]: /nix/store/bgrghq0nlszbdc10k960syicnis118lc-udev-rules/99-local.rules:35 Invalid value "/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia%n c $(grep nvidia-frontend /p>
Dec 01 21:01:32 grr systemd-udevd[3360]: /nix/store/bgrghq0nlszbdc10k960syicnis118lc-udev-rules/99-local.rules:34 Invalid value "/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-modeset c $(grep nvidia-front>
Dec 01 21:01:32 grr systemd-udevd[3360]: /nix/store/bgrghq0nlszbdc10k960syicnis118lc-udev-rules/99-local.rules:33 Invalid value "/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend />
~~~
