From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubelet service doesn't start
Date: Thu, 16 Feb 2017 23:35:40 +0000
Message-ID: <22887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22887
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to experiment with kubernetes, I used offlinehacker's kubernetes profile from https://github.com/xtruder/nix-profiles/blob/master/profiles/kubernetes.nix. Once kubernetes roles are defined, though, my nixos-rebuild fails:

```
starting the following units: docker.socket, kube-dns.service
the following new units were started: cbr0-netdev.service, network-link-cbr0.service, sys-devices-virtual-net-cbr0.device, sys-subsystem-net-devices-cbr0.device
warning: the following units failed: kubelet.service, systemd-vconsole-setup.service

● kubelet.service - Kubernetes Kubelet Service
   Loaded: loaded (/nix/store/7hx62rrcb5xzlzhnavf02salm62pkk9w-unit-kubelet.service/kubelet.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2017-02-16 15:33:16 PST; 26s ago
  Process: 16413 ExecStartPre=/nix/store/1n692lhqbrnvqdnsmbcy7c5z47hbmxl1-unit-script/bin/kubelet-pre-start (code=exited, status=1/FAILURE)
      CPU: 15ms

Feb 16 15:33:15 toothless systemd[1]: Starting Kubernetes Kubelet Service...
Feb 16 15:33:16 toothless kubelet-pre-start[16413]: rm: cannot remove '/opt/cni/bin/*': No such file or directory
Feb 16 15:33:16 toothless kubelet-pre-start[16413]: ln: target '/opt/cni/bin' is not a directory
Feb 16 15:33:16 toothless systemd[1]: kubelet.service: Control process exited, code=exited status=1
Feb 16 15:33:16 toothless systemd[1]: Failed to start Kubernetes Kubelet Service.
Feb 16 15:33:16 toothless systemd[1]: kubelet.service: Unit entered failed state.
Feb 16 15:33:16 toothless systemd[1]: kubelet.service: Failed with result 'exit-code'.
```

Given the error message, I'm not surprised it failed, though I am surprised that this service could ever be expected to work since /opt doesn't exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22887
