From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Merge staging-next into master
Date: Tue, 24 Jul 2018 14:04:38 +0000
Message-ID: <44009.c407418417@nixpkgs.nixlore.dev>
In-Reply-To: <44009@nixpkgs.nixlore.dev>
References: <44009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44009#issuecomment-407418417
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to merge this now, but the situation is not ideal. Here are the facts:

- master had a mass-rebuild due to GHC yesterday
- master is broken for nixos due to https://github.com/NixOS/nixpkgs/issues/43650 - another mass rebuild
- staging-next includes fixes for macos (mostly haskell builds) in https://github.com/NixOS/nixpkgs/issues/41340
- staging-next has practically almost finished the builds yesterday

So I see two options:

a) mass rebuilds on master (ofborg suffers)
b) mass rebuilds on staging-next (no sight of having all these fixes hit master anytime soon, while linux and macos are both degraded)

I think a) is arguably better, but https://github.com/NixOS/ofborg/issues/66 should prevent these in the future.

Eval of master after merge: https://hydra.nixos.org/eval/1470684
