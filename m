From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:02:40 +0000
Message-ID: <44556.c410987072@nixpkgs.nixlore.dev>
In-Reply-To: <44556@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#issuecomment-410987072
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Let me start with the general question about acme. I like acme and Let's Encrypt very much myself, and I use it everywhere I can. I can think of only one (maybe two) scenarios where using acme is not possible.

1) When you don't have access to the internet at all, or you just don't have any means of responding to acme challenges.

2) When you need x509 certificates with non-DNS names in the subject section.

It's no secret that I plan to use cfssl and certmgr for a refactoring of the Kubernetes module. The Kubernetes PKI-setup in particular, requires certificates with rolenames like `system:controller-manager` and `system:scheduler` stamped in the certificate subject section, common name (CN) field. As far as I know, this is not something you can request with Let's Encrypt? 

.. and even if you could change the default system role names to something like `controller-manager.kubernetes.domain.org`, you would not be able to use Kubernetes without opening your cluster to the internet. IMHO, cluster-components should be able to communicate via TLS without depending on external services.

All that said; I really wish products like cfssl or Vault PKI had support for the acme protocol. That though, would also require a change of the NixOS acme module, AFAIK? It's hardcoded for Let's Encrypt as issuer :).
