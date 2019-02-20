From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 20 Feb 2019 17:57:52 +0000
Message-ID: <45670.c465687627@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465687627
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On every so often the tests breaks cycling with following error. I'm running tests with cpu count set to `$(nproc)`, so it might be a race condition between cni and docker, any ideas?

```
kubelet[2203]: E0220 17:55:50.116782    2203 kuberuntime_sandbox.go:68] CreatePodSandbox for pod "nginx-8956df8db-x9zb4_default(7ddd7fb8-3538-11e9-b977-525400123456)" failed: rpc error: code = Unknown desc = [failed to set up sandbox container "d2a87a386e3ba5a616f1917f53d5e8cdfd810e0806acd2445b9fbaa955181106" network for pod "nginx-8956df8db-x9zb4": NetworkPlugin cni failed to set up pod "nginx-8956df8db-x9zb4_default" network: failed to set bridge addr: "docker0" already has an IP address different from 10.1.0.1/24, failed to clean up sandbox container "d2a87a386e3ba5a616f1917f53d5e8cdfd810e0806acd2445b9fbaa955181106" network for pod "nginx-8956df8db-x9zb4": NetworkPlugin cni failed to teardown pod "nginx-8956df8db-x9zb4_default" network: running [/nix/store/0a9hwaxd5vln0h9j7rkcvh8kmzc41dfm-iptables-1.8.2/bin/iptables -t nat -D POSTROUTING -s 10.1.0.98/24 -j CNI-2f2a5e44feafab3d2782369f -m comment --comment name: "mynet" id: "d2a87a386e3ba5a616f1917f53d5e8cdfd810e0806acd2445b9fbaa955181106" --wait]: exit status 2: iptables v1.8.2 (legacy): Couldn't load target `CNI-2f2a5e44feafab3d2782369f':No such file or directory
kube# [  161.400595] kubelet[2203]: Try `iptables -h' or 'iptables --help' for more information.
```

Edit: it's a single node setup
