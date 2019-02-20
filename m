From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 20 Feb 2019 18:11:55 +0000
Message-ID: <45670.c465692712@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465692712
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On other local machine, where i'm running nested virtualization and everything is running really slow, i'm getting following error when running test. Yes i named VM running test `kube`

```
kube: running command: kubectl get node kube.my.zyx | grep -w Ready
kube# Error from server (NotFound): nodes "kube.my.zyx" not found
kube: exit status 1
(0.35 seconds)
kube# [  203.696806] flannel[3510]: I0220 18:09:21.325902    3510 kube.go:133] Node controller sync successful
kube# [  203.712007] flannel[3510]: I0220 18:09:21.326098    3510 main.go:244] Created subnet manager: Kubernetes Subnet Manager - kube.my.zyx
kube# [  203.736696] flannel[3510]: I0220 18:09:21.326228    3510 main.go:247] Installing signal handlers
kube# [  203.751432] flannel[3510]: I0220 18:09:21.328038    3510 main.go:386] Found network config - Backend type: vxlan
kube# [  203.763631] flannel[3510]: I0220 18:09:21.328205    3510 vxlan.go:120] VXLAN config: VNI=1 Port=0 GBP=false DirectRouting=false
kube# [  203.771951] flannel[3510]: E0220 18:09:21.328495    3510 main.go:289] Error registering network: failed to acquire lease: node "kube.my.zyx" not found
kube# [  203.789721] flannel[3510]: I0220 18:09:21.335167    3510 main.go:366] Stopping shutdownHandler...
kube# [  203.802968] systemd[1]: flannel.service: Main process exited, code=exited, status=1/FAILURE
```
