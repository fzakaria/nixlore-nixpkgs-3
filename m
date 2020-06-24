From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Wed, 24 Jun 2020 00:06:47 +0000
Message-ID: <67970.c648490417@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-648490417
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pushing the limits!

How about trying out dbus-broker instead of dbus? It should be a drop-in
replacement with better performance

On Wed, Jun 24, 2020, 00:52 davidak <notifications@github.com> wrote:

> Hello again.
>
> I'm now able to run 250 nixos-containers! System rebuild uses 28 GB RAM.
> The important part of the configuration is:
>
>   # raise limits to support many containers
>
>   boot.kernel.sysctl = {
>
>     # Fix "Failed to allocate directory watch: Too many open files"
>
>     # or "Insufficent watch descriptors available."
>
>     "fs.inotify.max_user_instances" = 524288; # max (uses up to 512 MB kernel memory)
>
>     # Fix "Failed to add ... to directory watch: inotify watch limit reached"
>
>     "fs.inotify.max_user_watches" = 524288; # max (uses up to 512 MB kernel memory)
>
>     # Fix full PIDs, check with `lsof -n -l | wc -l` (default 32768)
>
>     "kernel.pid_max" = 4194303; # 64-bit max
>
>   };
>
>
> When i try to run 300, i get this errors:
>
> Jun 24 00:01:21 targets-host systemd[1]: Starting Container 'target296'...
>
> Jun 24 00:01:21 targets-host dbus-daemon[770]: [system] The maximum number of active connections for UID 0 has been reached (max_connections_per_user=256)
>
> Jun 24 00:01:21 targets-host dbus-daemon[770]: [system] The maximum number of active connections for UID 0 has been reached (max_connections_per_user=256)
>
> ...
>
>
> That is a known problem in D-Bus:
> https://gitlab.freedesktop.org/dbus/dbus/-/issues/97
>
> Even a nixos-rebuild fails 😄
>
> [root@nixos:~]# nixos-rebuild switch
>
> building Nix...
>
> building the system configuration...
>
> these derivations will be built:
>
>   /nix/store/bl14dd8symiqbqnvsy7rbg3kbnqzqsny-system-units.drv
>
>   /nix/store/wjsz4yil7bp5fnpb9l85rnh9gy7n9138-etc.drv
>
>   /nix/store/w7x8k22y30ism8w375nbqcdaw1aj2mhn-nixos-system-targets-host-19.09.2370.e10c65cdb35.drv
>
> building '/nix/store/bl14dd8symiqbqnvsy7rbg3kbnqzqsny-system-units.drv'...
>
> building '/nix/store/wjsz4yil7bp5fnpb9l85rnh9gy7n9138-etc.drv'...
>
> building '/nix/store/w7x8k22y30ism8w375nbqcdaw1aj2mhn-nixos-system-targets-host-19.09.2370.e10c65cdb35.drv'...
>
> org.freedesktop.DBus.Error.LimitsExceeded: The maximum number of active connections for UID 0 has been reached
>
> warning: error(s) occurred while switching to the new configuration
>
>
> So we might want to limit nixos-containers to 250 for now or at least show
> a warning, until this is fixed.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-648468609>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI4T23DJEELL6ZVCT5LRYEW2TANCNFSM4ITANJYA>
> .
>
