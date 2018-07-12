From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes 1.10.5 is unusable, auth is not working
Date: Thu, 12 Jul 2018 21:30:10 +0000
Message-ID: <43395.c404656897@nixpkgs.nixlore.dev>
In-Reply-To: <43395@nixpkgs.nixlore.dev>
References: <43395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43395#issuecomment-404656897
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit The issue is that there is no default service-account signing key and certificate set on the vanilla cluster. In order for kubedns to work, you currently need to add a serviceAccountKeyFile and a caFile as minimum to the kube-apiserver and kube-controller-manager.

PKI is a difficult subject and I have mixed feelings about adding dummy certificates and keys to the module, because... On one hand it would be nice to have the cluster running with minimal config like the one you posted above, one the other hand I would not want anyone actually using dummy certs in real life. 

Another option is to add cfssl as dependency and auto-generate all certs needed for the cluster.

But.. Since we are probably soon upgrading to v1.11, we also need to consider some of the in-cluster bootstrapping mechanisms. And I believe we are soon up for a bigger rewrite of the module in that case anyway. What do you say @srhb and @steveeJ ?
