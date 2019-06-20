From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Calico on Kubernetes
Date: Thu, 20 Jun 2019 10:59:27 +0000
Message-ID: <53601.c503981279@nixpkgs.nixlore.dev>
In-Reply-To: <53601@nixpkgs.nixlore.dev>
References: <53601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53601#issuecomment-503981279
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've managed to hack around it by:

 - [mounting `/opt/cni/bin`](https://code.hackerspace.pl/hscloud/tree/cluster/kube/lib/calico.libsonnet?id=73cef11c8534edeaab7763df1018c55b8afdd157#n222) into the calico-node daemonset so that it can write its plugins there
 - [overriding `systemd.services.kubelet.preStart`](https://code.hackerspace.pl/hscloud/tree/nix/cluster-configuration.nix?id=0de4368f5c2a7881daabf1c6fe9f247c737594b1#n242) to remove the current nix CNI plugin installation

Once Calico DaemonSets are scheduled on nodes, those nodes will then correctly start pods that want to use Calico.

But agreed, we'd be better off packaging Calico in Nix.
