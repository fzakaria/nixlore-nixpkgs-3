From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Thu, 14 Feb 2019 10:02:07 +0000
Message-ID: <45670.c463567275@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-463567275
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok.. Turns out that having multiple CA's is too big of a refactor for this PR. Here's how I tried to fix the etcd security issue for now:

- Let flannel use kubernetes as configuration backend. Meaning that it communicates with kube-apiserver instead of directly with etcd.
- Because of the flannel change, we can now isolate etcd on the master node letting it listen only on loopback and closing ports 2379 and 2380 in the firewall.

Have a look at 54c09c009c96d7f1795fe9d65d37db08e3730ef7 in particular. This also implies merging of https://github.com/NixOS/nixpkgs/pull/55649 by the way.

Let me know what you think @fpletz @tomberek @MasseGuillaume @srhb @colemickens 

We'll have to revisit this later, especially when we want "easyCerts"-support for multi-master clusters. But since easyCerts only supports a single-master setup for other reasons, it's ok to isolate the single etcd instance, IMO.
