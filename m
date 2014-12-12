From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [14.12] Containers fixes
Date: Fri, 12 Dec 2014 21:21:23 +0000
Message-ID: <5309.c66837226@nixpkgs.nixlore.dev>
In-Reply-To: <5309@nixpkgs.nixlore.dev>
References: <5309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5309#issuecomment-66837226
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is config i'm using for testing with lxc:

```
lxc.utsname = test
lxc.arch = x86_64-linux
lxc.tty = 6
lxc.pts = 1024

## Capabilities
lxc.cap.drop = audit_control audit_write mac_admin mac_override mknod setfcap sys_boot sys_module sys_pacct sys_rawio sys_time

## Devices
lxc.cgroup.devices.deny = a # Deny access to all devices

# Allow to mknod all devices (but not using them)
lxc.cgroup.devices.allow = c *:* m
lxc.cgroup.devices.allow = b *:* m

lxc.cgroup.devices.allow = c 1:3 rwm
lxc.cgroup.devices.allow = c 1:5 rwm
lxc.cgroup.devices.allow = c 1:8 rwm
lxc.cgroup.devices.allow = c 1:9 rwm
lxc.cgroup.devices.allow = c 4:0 rwm
lxc.cgroup.devices.allow = c 4:1 rwm
lxc.cgroup.devices.allow = c 4:2 rwm
lxc.cgroup.devices.allow = c 4:3 rwm
lxc.cgroup.devices.allow = c 5:0 rwm
lxc.cgroup.devices.allow = c 5:1 rwm
lxc.cgroup.devices.allow = c 5:2 rwm
lxc.cgroup.devices.allow = c 10:229 rwm
lxc.cgroup.devices.allow = c 136:* rwm
lxc.cgroup.devices.allow = c 254:0 rwm

lxc.autodev = 1
lxc.mount.auto = proc sys cgroup
lxc.mount.entry = tmpfs run tmpfs nosuid,nodev,noexec,mode=0755,size=128m 0 0
lxc.mount.entry = tmpfs tmp tmpfs nosuid,nodev,noexec,mode=1777,size=1g 0 0

## Network
lxc.network.type = veth
lxc.network.name = eth0
lxc.network.flags = up
```

I start with: `sudo lxc-start --name test -f lxctest.conf -s lxc.rootfs=/var/lib/containers/test -s lxc.network.link=cbr0 /init`
