From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Tue, 30 Dec 2014 14:50:58 +0000
Message-ID: <2281.c68362045@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68362045
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this should be optional, and if hydra does not build it, i think
it's minor issue and i think it should be already merged in.
On Dec 30, 2014 12:16 PM, "Peter Simons" notifications@github.com wrote:

> How about this: we create a switch in ~/.nixpkgs/config.nix that says deterministicBuilds
> = true|false;. If this setting is disabled -- the default -- then we
> compile gcc with profile-guided optimization, etc. Those who prefer their
> builds to be totally reproducible -- even at the cost of performance and/or
> features.
> 
> I'm not sure whether Hydra can build (and distribute) yet another copy of
> all of Nixpkgs, so maybe the deterministic-build crowd wouldn't be able to
> get more than, say, an extended stdenv from hydra.nixos.org, but this
> issue feels minor and probably can be solved over time.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68348757.
