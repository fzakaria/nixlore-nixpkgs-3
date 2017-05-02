From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 1.3.2 -> 1.5.0
Date: Tue, 02 May 2017 16:34:03 +0000
Message-ID: <25369.c298689019@nixpkgs.nixlore.dev>
In-Reply-To: <25369@nixpkgs.nixlore.dev>
References: <25369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25369#issuecomment-298689019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my laptop:

```
hack/build-go.sh took 210 seconds
```

the whole build probably takes probably twice the time (fixup takes a while).

```
$ du -h bin/*
1,1M    host-local
59M     kube-apiserver
59M     kube-controller-manager
59M     kubectl
59M     kubelet
59M     kube-proxy
59M     kubernetes
59M     kube-scheduler
1,1M    loopback
59M     oadm
25M     oc
59M     openshift
59M     openshift-deploy
59M     openshift-docker-build
59M     openshift-recycle
59M     openshift-router
59M     openshift-sti-build
59M     origin
59M     osadm
59M     osc
2,4M    sdn-cni-plugin
1019M   total
```

so it is a mix of computation and i/o
