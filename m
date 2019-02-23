From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Demo] splice.nix: poor man's implementation of Gentoo-like use-flags
Date: Sat, 23 Feb 2019 00:21:40 +0000
Message-ID: <56109.c466593124@nixpkgs.nixlore.dev>
In-Reply-To: <56109@nixpkgs.nixlore.dev>
References: <56109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56109#issuecomment-466593124
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second thought, this seems to be basic needed change. Just replace `poorMansUseFlags` with `use`. Then `nixpkgs.config.use` will override *scope*, not *pkgs* (which can be overriden with `packageOverrides` or overlays). The only minor issue is the use if `(//)`, which isn't recursive, but well I don't know if this is needed here.

The actual `config.use` then can be constructed on-the-site - no need to upstream `useDefinitions`, but still possible to share. As Hydra problem and configuration space explosion problems don't yet have a nice solution, I doubt actual use flags can be upstreamed here.

The consensus on naming things has indeed to go through RFC. But what is nice about this PR, it doesn't need that consensus, so I guess this (this idea, I mean) can be merged without RFC.

We can also cc Graham C. on whether RFC is required for this.
