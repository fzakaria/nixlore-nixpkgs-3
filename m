From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sat, 20 Oct 2018 22:00:34 +0000
Message-ID: <48749.c431621341@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431621341
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See  `man machine.slice`:

> A unit configuration file whose name ends in ".slice" encodes information about a slice unit. A slice unit is a concept for hierarchically
 >managing resources of a group of processes. This management is performed by creating a node in the Linux Control Group (cgroup) tree.

...

>  By default, service and scope units are placed in system.slice, virtual machines and containers registered with systemd-machined(1) are found
>  in machine.slice, and user sessions handled by systemd-logind(1) in user.slice. See systemd.special(5) for more information.


The weird thing is. Nixos containers _are_ registered with `systemd-machined`  ,  but they don't show up in the `machine.slice` CGroup



_Edit_:  This is because `--keep-unit` is passed to `systemd-nspawn`  which according
to the bit vaguely worded docs seem to suggest that in that case the container isn't added to `machine.slice`

> -S, --slice=
>           Make the container part of the specified slice, instead of the default machine.slice. This applies only if the machine is run in its own
>           scope unit, i.e. if --keep-unit isn't used.


I manually verified this by doing:
```
  systemd.services.debian.script = "${config.systemd.package}/bin/systemd-nspawn -b -D /tmp/debianroot --keep-unit";
```

where `/tmp/debianroot` is a rootfs set up with `debootstrap jessie /tmp/debianroot`

Interestingly though,   the debian container does not appear under `system-container.slice` but directly
under `system.slice`:

```
system.slice
├─debian.service
             │ ├─20122 /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash -e /nix/store/p1scr8k4npa2azxzfr94742vy5rbj7hg-unit-script-deb>
             │ ├─payload
             │ │ ├─20125 /lib/systemd/systemd
             │ │ ├─20140 /lib/systemd/systemd-journald

```

vs containers created by NixOS appearing like this:

```
system.slice
├─system-container.slice
             │ └─container@aaaa.service
             │   ├─payload
             │   │ ├─9651 systemd
             │   │ ├─9878 /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/systemd-journald
             │   │ ├─9904 nscd
             │   │ ├─9908 /nix/store/xrn5x3ic57ccgpf9dq5g0arfhmymr31p-dbus-1.12.10/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --s>
             │   │ ├─9930 /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/lib/systemd/systemd-logind
             │   │ └─9970 agetty --login-program /nix/store/vykxgkzyajk45y0nl7cal99wymv1snxg-shadow-4.6/bin/login --noclear --keep-baud console 115200,>
             │   └─supervisor
             │     └─9643 /nix/store/h3pzqhlqsfh3vads4f0m8abp6pjr45jx-systemd-239/bin/systemd-nspawn --keep-unit -M aaaa -D /var/lib/containers/aaaa -
```

**So the question still remains. Who is creating the `system-container.slice` CGroup, and why is systemd failing at creating it?**

I've been grepping through the nixos source code, but I can't find why this slice is created
