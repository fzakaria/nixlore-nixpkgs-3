From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes 1.10.5 is unusable, auth is not working
Date: Thu, 12 Jul 2018 21:46:04 +0000
Message-ID: <43395.c404660946@nixpkgs.nixlore.dev>
In-Reply-To: <43395@nixpkgs.nixlore.dev>
References: <43395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43395#issuecomment-404660946
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, we should not add dummy certificates at all.

An option to autogenerate certificates at startup would be fine, guarded by some bootstrap file and plenty of documentation for the option.

I think the services.kubernetes.roles quick setup is more cute than really reliable in most cases, but it's great for dev setupts, so keeping something similar to insulate beginners from the whole mess of k8s options is still a good idea after a rewrite.

I also think the current philosophy of mostly exposing the component options directly through nix (ie a 1-1 correspondence between option names and flags/kubecfgs) coupled with an easy-mode wrapper is really excellent, so I think we should still prioritize that if possible. It could definitely do with some cleanup though.
