From: "srl295" <srl295@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtmanager: virt-install depends on file
Date: Fri, 11 May 2018 19:44:34 +0000
Message-ID: <40177.c388466976@nixpkgs.nixlore.dev>
In-Reply-To: <40177@nixpkgs.nixlore.dev>
References: <40177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40177#issuecomment-388466976
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK got a repro. From the nixos demo image ( `18.03.132021.c0c5571ec1a` on virtualbox…
- `sudo -i`
- add to `/etc/nixos/configuration.nix`: 
```
virtualisation.libvirtd.enable = true;
```
- `nixos-rebuild switch`
(the following 2 are not necessary, but I am including them for completeness)
- `nix-env -i libguestfs`
- `nix-env -iA nixos.libguestfs`
( I forgot that `virt-install` was part of `virtmanager`)
- `nix-env -iA nixos.virtmanager`
- `file /etc/NIXOS`
(fails, `file` is not installed)

Now, the fun part

```
[root@nixos:~]# virt-install --name centos6$$ --graphics none --initrd-inject=/etc/NIXOS  --disk none --location http://mirror.i3d.net/pub/centos/6/os/x86_64/ --memory 1                     
WARNING  KVM acceleration not available, using 'qemu'
WARNING  Did not find 'console=ttyS0' in --extra-args, which is likely required to see text install output from the guest.

Starting install...
Retrieving file vmlinuz...                                                                      | 4.1 MB  00:00:02     
Retrieving file initrd.img...                                                                   |  40 MB  00:00:08     
ERROR    Failed to file command for rhel4 initrd detection
Traceback (most recent call last):
  File "/nix/store/qr3nr2yb7230dpflbkafi0ai2iknamnd-virt-manager-1.5.1/share/virt-manager/virtinst/initrdinject.py", line 31, in _rhel4_initrd_inject
    stderr=subprocess.PIPE)
  File "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
ERROR    Could not start storage pool: cannot open directory '/var/lib/libvirt/boot': No such file or directory
Domain installation does not appear to have been successful.
If it was, you can restart your domain by running:
  virsh --connect qemu:///system start centos61029
otherwise, please restart your installation.

[root@nixos:~]# file
file: command not found
```

But if I install `file` the error goes away

```
[root@nixos:~]# nix-env -iA nixos.file
installing 'file-5.32'
building '/nix/store/4y9s9xasx7nkcrsxlvksm3wigwhcgh9j-user-environment.drv'...
created 250 symlinks in user environment

[root@nixos:~]# virt-install --name centos6$$ --graphics none --initrd-inject=/etc/NIXOS  --disk none --location http://mirror.i3d.net/pub/centos/6/os/x86_64/ --memory 1 
WARNING  KVM acceleration not available, using 'qemu'
WARNING  Did not find 'console=ttyS0' in --extra-args, which is likely required to see text install output from the guest.

Starting install...
Retrieving file vmlinuz...                                                                      | 4.1 MB  00:00:00     
Retrieving file initrd.img...                                                                   |  40 MB  00:00:03     
ERROR    Could not start storage pool: cannot open directory '/var/lib/libvirt/boot': No such file or directory
Domain installation does not appear to have been successful.
If it was, you can restart your domain by running:
  virsh --connect qemu:///system start centos61029
otherwise, please restart your installation.

[root@nixos:~]# 
```
