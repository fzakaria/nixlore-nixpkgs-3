From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos tests fails depending on its name
Date: Mon, 29 Jan 2018 18:35:35 +0000
Message-ID: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixos tests may fail depending on their name

### Steps to reproduce
```
$ cat a.nix
with import <nixpkgs/nixos/lib/testing.nix> { system="x86_64-linux"; };
makeTest {
  name = "run-predictableInterfaceNames-predictable-with-networkd";

  machine = { config, pkgs, ... }: {
  };

  testScript = ''
    $machine->succeed("true");
  '';
}
$  nix-build a.nix     
these derivations will be built:
  /nix/store/2844j0qrnxjzyxa1s3cwg9nnxdfw3zsj-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd.drv
building path(s) ‘/nix/store/zc5fz0nry32k354gqchiw135mdn9hhgg-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd’
starting VDE switch for network 1
running the VM test script
machine: must succeed: true
machine: waiting for the VM to finish booting
machine: starting vm
machine# Formatting '/tmp/nix-build-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-machine/machine.qcow2', fmt=qcow2 size=536870912 cluster_size=65536 lazy_refcou6
machine# qemu-system-x86_64: -usbdevice tablet: '-usbdevice' is deprecated, please use '-device usb-...' instead
machine# qemu-system-x86_64: -monitor unix:./monitor: Failed to connect socket ./monitor: No such file or directory
error: Can't use an undefined value as a symbol reference at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 275.
Can't use an undefined value as a symbol reference at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 275.
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
builder for ‘/nix/store/2844j0qrnxjzyxa1s3cwg9nnxdfw3zsj-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd.drv’ failed with exit code 4
error: build of ‘/nix/store/2844j0qrnxjzyxa1s3cwg9nnxdfw3zsj-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd.drv’ failed
```
If you change the name to "blah" the test succeeds.

At some point I thought it may be due to the length of the name, but if I change the name to
`blablahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahh`
I get a different failure:
```
building path(s) ‘/nix/store/h9sf3b5ls0s4s3kbj6nk9g8rwq2h4fr5-vm-test-run-blablahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahb’
starting VDE switch for network 1
Died at /nix/store/22rg6kabcnqjadb6ajfdxqk8sq415dq3-nixos-test-driver/bin/.nixos-test-driver-wrapped line 45, <$stdoutR> line 1.
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
builder for ‘/nix/store/y5hx2j4kfppa3pzspy9iszk8ay5adiyh-vm-test-run-blablahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahbl2
error: build of ‘/nix/store/y5hx2j4kfppa3pzspy9iszk8ay5adiyh-vm-test-run-blablahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahblahbld
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 18.03pre125953.5402412b972 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125953.5402412b972"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34393
