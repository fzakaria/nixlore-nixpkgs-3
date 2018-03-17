From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: nixos/kubernetes: Fix tests on Hydra and OfBorg
Date: Sat, 17 Mar 2018 04:06:27 +0000
Message-ID: <37199.c373892575@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199#issuecomment-373892575
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to get stuck here:

```
machine1: running command: kubectl get pod redis | grep Running
[...]
machine1# [   70.895417] kubelet[1394]: I0317 03:50:04.953107    1394 plugins.go:412] Calling network plugin cni to set up pod "probe_default"
machine1# [   70.898231] kubelet[1394]: I0317 03:50:04.955162    1394 cni.go:284] Got netns path /proc/3271/ns/net
machine1# [   70.899945] kubelet[1394]: I0317 03:50:04.955179    1394 cni.go:285] Using podns path default
machine1# [   70.902613] kubelet[1394]: I0317 03:50:04.955243    1394 cni.go:256] About to add CNI network cni-loopback (type=loopback)
machine1# [   70.905511] kubelet[1394]: E0317 03:50:04.955271    1394 cni.go:259] Error adding network: failed to find plugin "loopback" in path [/opt/loopback/bin /opt/cni/bin]
machine1# [   70.910955] kubelet[1394]: E0317 03:50:04.955287    1394 cni.go:220] Error while adding to cni lo network: failed to find plugin "loopback" in path [/opt/loopback/bin /opt/cni/bin]
```

Note that last line. I'm not a K8S guru, so I'll have to give some thought to both

* what is wrong, and
* how to fix it
