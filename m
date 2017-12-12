From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Tue, 12 Dec 2017 23:36:09 +0000
Message-ID: <32496.rc156527544@nixpkgs.nixlore.dev>
In-Reply-To: <32496.rc156210913@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.rc156210913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r156527544
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -1,35 +1,130 @@
> [...]
> +      # This will yield duplicated units if the user mounts a filesystem multiple times
> +      # or additionally mounts subvolumes, but going the other way around via devices would
> +      # yield duplicated units when a filesystem spans multiple devices.
> +      # This way around seems like the more sensible default.
> +      services.btrfs.autoScrub.fileSystems = mkDefault (mapAttrsToList (name: fs: fs.mountPoint)
> +      (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems));
> +
> +      # did not manage to do it via the usual btrfs-scrub@.timer/.service

@joachifm the full story:

What I initially tried to achieve was this, which seems to be the usual solution on other distros (copied from Arch Linux):

`btrfs-scrub@.timer`:
```
[Unit]
Description=Monthly Btrfs scrub on %f

[Timer]
OnCalendar=monthly
AccuracySec=1d
Persistent=true

[Install]
WantedBy=multi-user.target
```

`btrfs-scrub@.service`:
```
[Unit]
Description=Btrfs scrub on %f

[Service]
Nice=19
IOSchedulingClass=idle
ExecStart=/usr/bin/btrfs scrub start -B %f
```

enabling specific units for scrubbing:
```
> systemctl enable btrfs-scrub@$(systemd-escape /).timer
Created symlink /etc/systemd/system/multi-user.target.wants/btrfs-scrub@-.timer → /usr/lib/systemd/system/btrfs-scrub@.timer.
> systemctl enable btrfs-scrub@$(systemd-escape /home).timer
Created symlink /etc/systemd/system/multi-user.target.wants/btrfs-scrub@-home.timer → /usr/lib/systemd/system/btrfs-scrub@.timer.
```
each parameterized timer unit will execute a corresponding parameterized service unit.

My issues:

Packing the units (without [Install], of course) works fine using `systemd.services/timers."btrfs-scrub@"`. But enabling the parameterized timers was problematic: I came up with a few variants (should have kept the code to show it to you…), trying to use `wants` / `wantedBy` and `aliases` to create the required symlinks. But as soon as something like that is added to the timer, the timer file suddenly is empty like this:

```
[Unit]

[Timer]
```
without any error message. The only thing I noted in the logs was that sometimes it tried to start `btrfs-scrub@timers.timer`, but I have no idea where the `timers` parameterization came from - from `timers.target`? But how?

(I found no exapmle in NixOS where something similar is done.)

So I tried to have only a single timer, activating a list of services, but a timer can only start a single services.  Which lead me to the non-templated version you see here.
