From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add csdp support for Micromega tactics in Coq.
Date: Tue, 29 Sep 2015 19:23:40 +0000
Message-ID: <9765.c144162425@nixpkgs.nixlore.dev>
In-Reply-To: <9765@nixpkgs.nixlore.dev>
References: <9765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9765#issuecomment-144162425
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roconnor: could this patch to coq be opt-in? As-is, it is opt-out: it can be disabled by setting the `csdp` argument of the coq derivation to `null`. I perceive it as a regression: without, the micromega tactic only work when csdp is installed, but this can be done through nix, or through the local system package manager, or by any other means, and independently. With this patch, `csdp` is turned into a build-time dependency, which looks wrong (indeed, coq does not need csdp to be built). Moreover, `csdp` does not currently build on darwin (because `gfortran` does not), and that breaks coq and what depends on it. Thanks.
