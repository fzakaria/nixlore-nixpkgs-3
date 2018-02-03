From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sat, 03 Feb 2018 10:55:15 +0000
Message-ID: <34363.c362797800@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#issuecomment-362797800
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: this is because rust "features" are normally handled by Cargo. The first versions of Carnix computed them once and for all, but this was incorrect because they might depend on the platform. The last release (0.6.4) is supposed to shrink them a little, at least in bytes if not in lines, by using more  appropriate features of Nix.

Some more context: in Rust, crates can have "features", which are supposed to be monotonic (i.e. features can't conflict), and might depend on the platform, or on other features, or sometimes on features in their dependent crates. In addition to that, some crates also have default features, which is a list of features activated unless specified otherwise.

Carnix 0.6.0 used an ugly idea to compute features: each crate A wanting a feature F from a dependency B would cause carnix to add a line of the form `A.F.from_B = true`, or sometimes `A.F.from_B = hasFeature A G` if feature F depends on whether feature G of A is active.

Carnix 0.6.4 does a better job by collecting features for all crates by passing them to feature-computing functions, which in turn pass them over to the dependencies' feature-computing function.

@boxofrox: I'd try it out. Do you use any feature from chrono from your "project" crate?
