From: "bebehei" <bebehei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker with thinlvm: pvcreate not in $PATH
Date: Sun, 17 Mar 2019 14:24:26 +0000
Message-ID: <57797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57797
X-GitHub-Login: bebehei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to run docker with [directlvm support](https://docs.docker.com/storage/storagedriver/device-mapper-driver/#configure-direct-lvm-mode-for-production).

I've set the necessary options for the docker daemon via the nixos options. The options are taken into account. But docker still fails. The journal shows the obvious answer: Docker can't find the commands.

```
$> journalctl --unit docker
[...]
Mar 17 14:43:46 falafel dockerd[14481]: Error starting daemon: error initializing graphdriver: error looking up command `pvcreate` while setting up direct lvm: exec: "pvcreate": executable file not found in $PATH
```

TBH, I don't know the correct solution. I've seen a few references to `lvm2` in the docker nix expression, but I don't know where to fix it exactly.

But I guess, the `overrides.conf` in the systemd service is wrong and just needs additionally the LVM path included:

```
$> grep PATH /etc/systemd/system/docker.service.d/overrides.conf
Environment="PATH=/nix/store/4fayzafn5gmsv08zf71azwpyrdihlh34-kmod-25/bin:/nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/bin:/nix/store/6ddj3i7yqdl8d6gk09c1sj4nqhb0ny8p-findutils-4.6.0/bin:/nix/store/xkzmszz7vp1wdgbpyfvb1wns2qlx9mhz-gnugrep-3.1/bin:/nix/store/j2kj1w5glbr5pg39ssihqk5622jjsghs-gnused-4.5/bin:/nix/store/y0782jzmcmvjz0wndzlq6kqzcw2d881g-systemd-239.20190219/bin:/nix/store/4fayzafn5gmsv08zf71azwpyrdihlh34-kmod-25/sbin:/nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/sbin:/nix/store/6ddj3i7yqdl8d6gk09c1sj4nqhb0ny8p-findutils-4.6.0/sbin:/nix/store/xkzmszz7vp1wdgbpyfvb1wns2qlx9mhz-gnugrep-3.1/sbin:/nix/store/j2kj1w5glbr5pg39ssihqk5622jjsghs-gnused-4.5/sbin:/nix/store/y0782jzmcmvjz0wndzlq6kqzcw2d881g-systemd-239.20190219/sbin"
$> grep PATH /etc/systemd/system/docker.service.d/overrides.conf | grep -i lvm
$>
```

### Steps to reproduce

Set:
- `virtualisation.docker.enable = true;`
- `virtualisation.docker.storageDriver = "devicemapper";`
- `virtualisation.docker.extraOptions = "--storage-opt dm.directlvm_device=/dev/mapper/luks-docker";`

Adapt the `directlvm_device` to match an empty blockdevice and run `nixos-rebuild switch`. The docker container shouldn't start up anymore 

## Technical details

```
$> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57797
