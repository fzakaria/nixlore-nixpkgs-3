From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu unexpectedly closed
Date: Sun, 16 Jun 2019 04:53:45 +0000
Message-ID: <63182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63182
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a server with several guest VMs. Upon using latest unstable, none of them are able to start anymore.

### Steps to reproduce

```
root@h-b:~# virsh start mail
error: Failed to start domain mail
error: internal error: qemu unexpectedly closed the monitor: 2019-06-16 04:50:50.126+0000: Domain id=2 is tainted: high-privileges
2019-06-16T04:50:53.160896Z qemu-system-x86_64: get_pci_config_device: Bad config data: i=0x10 read: 21 device: 1 cmask: ff wmask: c0 w1cmask:0
2019-06-16T04:50:53.160908Z qemu-system-x86_64: Failed to load PCIDevice:config
2019-06-16T04:50:53.160912Z qemu-system-x86_64: Failed to load virtio-balloon:virtio
2019-06-16T04:50:53.160914Z qemu-system-x86_64: error while loading state for instance 0x0 of device '0000:00:08.0/virtio-balloon'
2019-06-16T04:50:53.161065Z qemu-system-x86_64: load of migration failed: Invalid argument
```

However, using 2019-06-07 - 19.09pre181346.b3dd39ca0e9 still works fine.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.50, NixOS, 19.09pre182743.7815c86c104 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre182743.7815c86c104"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63182
