From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube and its drivers
Date: Wed, 31 Jan 2018 10:33:02 +0000
Message-ID: <34448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34448
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently, minikube comes with support for with 3 drivers for virtual machine generation applicable to NixOS:

### virtualbox
The default driver. Expects a `VBoxManage` command in `$PATH`, and maybe a setup similar to that:

```nix
virtualisation.virtualbox.host = {
  enable = true;
#  headless = true;
    };
```
`minikube start` failed for me with the following error message:

```
E0131 11:18:05.788454     553 start.go:165] Error starting host:  Error creating host: Error executing step: Creating VM.
: Error setting up host only network on machine start: The host-only adapter we just created is not visible. This is a well known VirtualBox bug. You might want to uninstall it and reinstall at least version 5.0.12 that is is supposed to fix this issue
```
Note `VBoxManage --version` reports `5.2.4r119758` ;-)

### [kvm](https://github.com/kubernetes/minikube/blob/master/docs/drivers.md#kvm-driver)
Deprecated, but should (still) work in theory, in concert with something like this:
```nix
virtualisation.libvirtd.enable = true;
users.extraUsers.myuser.extraGroups = [ "libvirtd" ];
networking.firewall.checkReversePath = false
```

At first, it complained about an unexpected EOF:
```
Starting local Kubernetes v0.0.0-master+c8a201669 cluster...
Starting VM...
E0131 11:09:15.203814   11796 start.go:159] Error starting host: Error getting state for host: unexpected EOF.

 Retrying.
E0131 11:09:15.203960   11796 start.go:165] Error starting host:  Error getting state for host: unexpected EOF
```

journal:
```
Jan 31 11:09:15 tp.flokli.de libvirtd[11587]: 2018-01-31 10:09:15.203+0000: 11587: info : libvirt version: 3.10.0
Jan 31 11:09:15 tp.flokli.de libvirtd[11587]: 2018-01-31 10:09:15.203+0000: 11587: info : hostname: tp.flokli.de
Jan 31 11:09:15 tp.flokli.de libvirtd[11587]: 2018-01-31 10:09:15.203+0000: 11587: error : virNetSocketReadWire:1808 : End of file while reading data: Input/output error
```

After a cleanup of `~/.minikube`, it however seemed to work - so it might be leftovers from the `virtualbox` run above.

### [kvm2](https://github.com/kubernetes/minikube/blob/master/docs/drivers.md#kvm2-driver)
Preferred over kvm, but expects a docker-machine-driver-kvm2 in `$PATH` that needs to be installed separately (see linked docs)

Maybe we want to add the kvm2 package to the minikube expression?

I'm not sure about whether we explicitly reference the required binaries instead of requiring them to be there at runtime.


### Steps to reproduce
```
minikube start [--vm-driver kvm/kvm2]
```


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03.git.499b3ed (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre126687.499b3edb306"`
 - channels(flokli): `"nixpkgs-unstable-18.03pre123927.5be70c39f3e, nixpkgs-18.03pre123927.5be70c39f3e, nixos-18.03pre123927.5be70c39f3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34448
