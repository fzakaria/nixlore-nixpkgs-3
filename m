From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Thu, 06 Sep 2018 09:41:11 +0000
Message-ID: <45670.c419031732@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-419031732
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Disabling the firewall shouldn't be required for the cluster to work.. But granted, some additional documentation on firewall-configuration could be helpful. I don't think the module should open ports automatically. Speaking of which, the kubernetes flannel module opens vxlan ports. I think we should consider removing that, and adding a release note about it. @srhb Do you agree?

I'll look into adding some docs on firewall config. In the meantime, have a look at this diff for my own test cluster: https://github.com/johanot/machines-mirror/commit/6878aecb0cb84e66ef8add383d6ae0c4ab366030 .. In particular, note the `trustedInterfaces = ["flannel.1"];` <- this is necessary for abritrary kube services to be reachable inside the cluster. For network isolation of incluster services, one should rely on kube-firewall or some external controller that enforces cluster network policies.

Regarding the etcd CA, you're right. My last line of defense was supposed to be that etcd only listen on loopback, but that's a lie. Flannel (on each node) needs etcd too - the apiserver is not the only client. I normally don't use flannel for my clusters, so I guess I totally overlooked that. In the future, I would like to replace flannel another CNI implemention like Calico or Kube-router that either doesn't use etcd at all, or use kubernetes crd's (apiserver as proxy) for storing state in etcd. ... But for now, I guess I'd have to try and generate a separate CA-cert for etcd.
