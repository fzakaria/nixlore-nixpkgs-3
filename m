From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Sat, 03 Dec 2016 09:56:39 +0000
Message-ID: <19023.c264629576@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-264629576
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've tried building and using Kubernetes on my NixOS server, however the **kubelet** service fails to start.

```
● kubelet.service - Kubernetes Kubelet Service
   Loaded: loaded (/nix/store/gfx7818g26xwr6niaxrkx14pzh5fv63c-unit-kubelet.service/kubelet.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2016-12-02 22:44:44 CET; 50ms ago
  Process: 31892 ExecStartPre=/nix/store/073cjqv5nyhhqimr19pk1pnyz6qvd9cf-unit-script/bin/kubelet-pre-start (code=exited, status=1/FAILURE)
 Main PID: 22022 (code=killed, signal=TERM)

Dec 02 22:44:42 server systemd[1]: Starting Kubernetes Kubelet Service...
Dec 02 22:44:44 server kubelet-pre-start[31892]: rm: cannot remove '/opt/cni/bin/*': No such file or directory
Dec 02 22:44:44 server kubelet-pre-start[31892]: ln: target '/opt/cni/bin' is not a directory
Dec 02 22:44:44 server systemd[1]: kubelet.service: Control process exited, code=exited status=1
Dec 02 22:44:44 server systemd[1]: Failed to start Kubernetes Kubelet Service.
Dec 02 22:44:44 server systemd[1]: kubelet.service: Unit entered failed state.
Dec 02 22:44:44 server systemd[1]: kubelet.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

If I try to start it manually, the **ln** command is failing.

```
# /nix/store/073cjqv5nyhhqimr19pk1pnyz6qvd9cf-unit-script/bin/kubelet-pre-start
149fb7872066: Loading layer [==================================================>] 21.32 MB/21.32 MB
rm: cannot remove '/opt/cni/bin/*': No such file or directory
ln: target '/opt/cni/bin' is not a directory
```

The problem is that I do not even have the /opt directory on my server at all:

```
# ls /
bin  boot  dev  etc  home  mnt  nix  proc  root  run  srv  sys  tmp  usr  var
```

This seems to fail [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes.nix#L605).
