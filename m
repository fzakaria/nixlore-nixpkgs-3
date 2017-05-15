From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Mon, 15 May 2017 20:48:32 +0000
Message-ID: <25752.c301600270@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-301600270
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  I didn't want to use entirely pypi2nix mainly to share these packages with the community (feedback, security, tests infra,...).  Moreover, there are also non python dependencies and some nixos modules that use Openstack applications.
All these python packages are mainly used by applications.

I don't understand why it is an objective to only have a single version of  python package even if I understand it is an objective to minimize the number of versions. What is the problem of having several versions of the same modules? It seems a goal of nix is to be able to manage them at runtime. Why it is not the case at "build time"?

Regarding the package `hacking`, their doc is saying: "Hacking pins its dependencies, as a new release of some dependency can break hacking based gating jobs. This is because new versions of dependencies can introduce new rules, or make existing rules stricter."

I will have a look at overlays since I never used them. And I will also try to use https://github.com/garbas/nixpkgs-python.
