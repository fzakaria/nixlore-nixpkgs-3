From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes - kubelet fails to run zfs when nixos on zfs root
Date: Sun, 30 Sep 2018 22:14:37 +0000
Message-ID: <47568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47568
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running kubernetes (on latest nixos unstable) it fails to start the kubelet when NixOS is installed on zfs.


### Steps to reproduce
Install NixOS on zfs root (and enable zfs as storageDriver for docker) and enable kubernetes.


## Technical details

Log errors from journalctl -u kubelet:

```
Sep 30 23:59:37 rhea kubelet[23447]: E0930 23:59:37.299908   23447 fs.go:425] Stat fs failed. Error: exec: "zfs": executable file not found in $PATH: "zfs zfs get -Hp all data/home" =>
Sep 30 23:59:37 rhea kubelet[23447]: E0930 23:59:37.300071   23447 fs.go:425] Stat fs failed. Error: exec: "zfs": executable file not found in $PATH: "zfs zfs get -Hp all data" =>
Sep 30 23:59:37 rhea kubelet[23447]: I0930 23:59:37.300571   23447 kubelet_node_status.go:269] Setting node annotation to enable volume controller attach/detach
Sep 30 23:59:37 rhea kubelet[23447]: I0930 23:59:37.303282   23447 cpu_manager.go:155] [cpumanager] starting with none policy
Sep 30 23:59:37 rhea kubelet[23447]: I0930 23:59:37.303305   23447 cpu_manager.go:156] [cpumanager] reconciling every 10s
Sep 30 23:59:37 rhea kubelet[23447]: I0930 23:59:37.303319   23447 policy_none.go:42] [cpumanager] none policy: Start
Sep 30 23:59:37 rhea kubelet[23447]: F0930 23:59:37.303364   23447 kubelet.go:1333] Failed to start ContainerManager failed to get rootfs info: cannot find filesystem info for device "data/root/nixos"
Sep 30 23:59:37 rhea systemd[1]: kubelet.service: Main process exited, code=exited, status=255/n/a
Sep 30 23:59:37 rhea systemd[1]: kubelet.service: Failed with result 'exit-code'.
Sep 30 23:59:37 rhea systemd[1]: kubelet.service: Consumed 1.220s CPU time
```

One fix may be to include the zfs tools in the PATH for the kubelet service, however that should ofc only be done when root is in fact on zfs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47568
