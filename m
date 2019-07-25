From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 18:15:53 +0000
Message-ID: <65001.c515156765@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515156765
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Workaround

Configure the containers to not autostart and start them manually, with some delay!

```
...
autoStart = false;
```

`for i in $(nixos-container list); do nixos-container start $i && sleep 10; done`

I added this to my configuration.nix, so it starts automatically:

```
  systemd.services.containers = {
    description = "containers, one after another to prevent overload";
    restartIfChanged = false;
    serviceConfig = {
      Type = "oneshot";
      User = "root";
    };
    script = ''
      for i in $(${pkgs.nixos-container}/bin/nixos-container list); do ${pkgs.nixos-container}/bin/nixos-container start $i && echo "$i started" && sleep 5 || break ; done
    '';
  };

  systemd.timers.containers = {
    description = "start containers 10 sec. after boot";
    wantedBy = [ "timers.target" ];
    timerConfig.OnBootSec = "10sec";
  };
```

## Fix

To fix this, we have to tell systemd to not overload the system while starting services (containers). I'm not sure how.

Current unit file of first container:

```
[Unit]
Description=Container '%i'
RequiresMountsFor=/var/lib/containers/%i

[Service]
Environment="INSTANCE=%i"
Environment="LOCALE_ARCHIVE=/nix/store/6zw7gxja0gvbdzm0gl73xydkdffwbapr-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/fh99crvzs78a176ls8s9xz38gdrvkqil-iproute2-4.20.0/bin:/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin:/nix/store/krhqmaqal0gklh15rs2bwrqzz8mg9lrn-findutils-4.6.0/bin:/nix/store/wnjv27b3j6jfdl0968xpcymlc7chpqil-gnugrep-3.3/bin:/nix/store/x1khw8x0465xhkv6w31af75syyyxc65j-gnused-4.7/bin:/nix/store/64w1hwm93r0bnbrq6dwprnqlc5dwaplj-systemd-239.20190219/bin:/nix/store/fh99crvzs78a176ls8s9xz38gdrvkqil-iproute2-4.20.0/sbin:/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/sbin:/nix/store/krhqmaqal0gklh15rs2bwrqzz8mg9lrn-findutils-4.6.0/sbin:/nix/store/wnjv27b3j6jfdl0968xpcymlc7chpqil-gnugrep-3.3/sbin:/nix/store/x1khw8x0465xhkv6w31af75syyyxc65j-gnused-4.7/sbin:/nix/store/64w1hwm93r0bnbrq6dwprnqlc5dwaplj-systemd-239.20190219/sbin"
Environment="TZDIR=/nix/store/5dqqp2qyyw1j69zg1r9iydjpbx9j886x-tzdata-2019a/share/zoneinfo"
Environment="root=/var/lib/containers/%i"

X-RestartIfChanged=false


Delegate=true
DevicePolicy=closed
EnvironmentFile=-/etc/containers/%i.conf
ExecReload=/nix/store/1bz78aznhiik30mv9gvvxi657qh0cz3f-reload-container
ExecStart=/nix/store/zqvzx5qvn39hzvcp434rl1i6fbnklmja-unit-script-container_target1-start 
ExecStartPost=/nix/store/dv636h9is4vnsqwxz098kj9lqghywqjl-unit-script-container_target1-post-start
ExecStartPre=/nix/store/zlbal9wfr19jaibn9zi942lwlz1nwk7b-unit-script-container_target1-pre-start
ExecStop=/nix/store/0i2swp812l3y928zs43qydbwck1xx2jb-unit-script-container_target1-pre-stop
KillMode=mixed
KillSignal=WINCH
Restart=on-failure
RestartForceExitStatus=133
Slice=machine.slice
SuccessExitStatus=133
SyslogIdentifier=container %i
Type=notify
```

from `/nix/store/zqvzx5qvn39hzvcp434rl1i6fbnklmja-unit-script-container_target1-start`

```
...
# Run systemd-nspawn without startup notification (we'll
# wait for the container systemd to signal readiness).
exec /nix/store/64w1hwm93r0bnbrq6dwprnqlc5dwaplj-systemd-239.20190219/bin/systemd-nspawn \
  --keep-unit \
  -M "$INSTANCE" -D "$root" $extraFlags \
  $EXTRA_NSPAWN_FLAGS \
  --notify-ready=yes \
  --bind-ro=/nix/store \
  --bind-ro=/nix/var/nix/db \
  --bind-ro=/nix/var/nix/daemon-socket \
  --bind="/nix/var/nix/profiles/per-container/$INSTANCE:/nix/var/nix/profiles" \
  --bind="/nix/var/nix/gcroots/per-container/$INSTANCE:/nix/var/nix/gcroots" \
  --link-journal=try-guest \
  --setenv PRIVATE_NETWORK="$PRIVATE_NETWORK" \
  --setenv HOST_BRIDGE="$HOST_BRIDGE" \
  --setenv HOST_ADDRESS="$HOST_ADDRESS" \
  --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
  --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
  --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
  --setenv HOST_PORT="$HOST_PORT" \
  --setenv PATH="$PATH" \
   \
   \
  /nix/store/mw1cfykspzbhmwdh5rwa40c2gjyyjd9x-container-init "${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
```

Maybe systemd should only start so many containers as the system has core and wait then until they are ready. Or just 1. Or make it an option with conservative setting 1, but users can experiment how many their system can start concurrently.
