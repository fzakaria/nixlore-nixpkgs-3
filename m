From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 13:21:47 +0000
Message-ID: <45670.c418113793@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-418113793
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Again thank you for the review. I agree with almost all your comments.
> I wish we could rely on mechanisms internal to k8s for bootstrapping. Maybe in the future...

I totally wish that too. However I'm not sure that will ever be possible. First of all because I think the Kubernetes core team is happy with outsourcing most of the bootstrapping tasks. It has become the defacto job of what is sometimes referred to as (term clash warning) "k8s deployments" - i.e. kubeadm, kube-up, kubespray etc.
Secondly, because most of what is in Kubernetes core already - in terms of security bootstrapping - is based cluster-components running in-cluster as daemonsets. This is not the approach we've chosen so far with the NixOS kubernetes module.

All in all, I think we should keep a close eye at what they are discussing in kubernetes sig-auth for the future of RBAC and TLS-bootstrapping. Also, it might be necessary to align our module closer to kubeadm (or one of the other major k8s toolboxes) in the future; in order to better take advantage of the builtin kubernetes features.

Take a look at:
https://github.com/NixOS/nixpkgs/pull/45670/commits/f4a9ba3932bd1e6a82e71d7977fce7cb1d92c7c7
I think you'll find that most of the doc-related comments can be resolved based on those changed.
however;
### The manual doesn't build now :(

because apparently `<xref linkend="sec-kubernetes"/>` is not the way to link to a manual section from a module option description. Please help.
