From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virt-Manager complains about missing qemu-img
Date: Sun, 31 Dec 2017 15:28:16 +0000
Message-ID: <33246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33246
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to create a new disk image using virt-manager it complains about missing qemu-img

> Error creating vol: Couldn't create storage volume 'generic.qcow2': 'internal error: creation of non-raw file images is not supported without qemu-img.'
> 
> Traceback (most recent call last):
>   File "/nix/store/xivnily0mb18h4jcxydn48r94z1sqdh5-virt-manager-1.4.3/share/virt-manager/virtManager/asyncjob.py", line 89, in cb_wrapper
>     callback(asyncjob, *args, **kwargs)
>   File "/nix/store/xivnily0mb18h4jcxydn48r94z1sqdh5-virt-manager-1.4.3/share/virt-manager/virtManager/createvol.py", line 314, in _async_vol_create
>     self.vol.install(meter=meter)
>   File "/nix/store/xivnily0mb18h4jcxydn48r94z1sqdh5-virt-manager-1.4.3/share/virt-manager/virtinst/storage.py", line 859, in install
>     "'%s': '%s'" % (self.name, str(e)))
> RuntimeError: Couldn't create storage volume 'generic.qcow2': 'internal error: creation of non-raw file images is not supported without qemu-img.'

Whoever qemu-img is availabel on the system:

```
which qemu-img                                                                                                                                                                                                                                                   
/run/current-system/sw/bin/qemu-img
```

### Steps to reproduce

Add virtmanager to installed packages

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.72, NixOS, 18.03pre123890.9d4de1eac81 (Impala)`                                                                                                                                                                                                         
 - multi-user?: `yes`                                                                                                                                                                                                                                                          
 - sandbox: `no`                                                                                                                                                                                                                                                               
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                                                                                            
 - channels(root): `"nixos-18.03pre123890.9d4de1eac81"`                                                                                                                                                                                                                        
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33246
