From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: nixos in lxc broken again
Date: Sat, 17 May 2014 20:53:44 +0000
Message-ID: <2681.c43423825@nixpkgs.nixlore.dev>
In-Reply-To: <2681@nixpkgs.nixlore.dev>
References: <2681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2681#issuecomment-43423825
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay i fixed it:

Looks like the problem was because cgroups were not mounted:

```
No control group support available, not creating root group.
```

This is example config that works for me :)

```
lxc.utsname = euganke
lxc.arch = x86_64
lxc.tty = 6
lxc.pts = 1024

## Capabilities
lxc.cap.drop = audit_write mac_admin mac_override mknod setfcap
lxc.cap.drop = sys_boot sys_module sys_pacct sys_rawio sys_time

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

## Mounts
lxc.mount.entry = /nix/store nix/store none defaults,bind.ro 0.0
lxc.autodev = 1

## Network
lxc.network.type = veth
lxc.network.name = eth0
lxc.network.flags = up
```

lxc-attach works too, seems like we are doing things right :)
