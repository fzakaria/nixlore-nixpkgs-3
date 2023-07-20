From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 12:59:03 +0000
Message-ID: <49862.r1539209857@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#pullrequestreview-1539209857
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this should be merged without a corresponding accepted RFC.

This has the potential to break a lot of things, there's a lot of deployment/CI systems that rely on various fetchers to have the same derivation name for caching and store copying. As long as we have that, the derivation name should either not be changed at all and stay a constant "source", or all types of fetchers should switch to the same name and synchronize that change, which is not trivial because you can have arbitrary combinations of Nix, Nixpkgs (and Hydra).

In addition, as is, this PR breaks the `sourceRoot`'s of third-party derivations using these fetchers. Yes we can fix those instances in Nixpkgs, but we can't for third-parties. This is a backwards-incompatible change and should therefore not be accepted like this.
