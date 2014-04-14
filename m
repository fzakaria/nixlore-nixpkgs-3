From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 15:17:53 +0000
Message-ID: <445.c40377775@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40377775
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to use ccache with hydra seems like something that should be
fixed when builds are repeatable.  All object results from ccache can in
theory be converted into fixed output derivations in nix, so it is pure.

In my usage of NixOS, I must have deterministic builds because I am using
trusted computing.  I cannot introduce any new software to my environment
without knowing that the compiler is already trusted, and without a known
checksum for the compiler, that just isn't possible.

It is possible to get around this by creating a NixOS distribution that
retains stdenvLinuxBoot4 and has all the other packages that are
deterministic.

Then, when gcc is actually needed because a derivation is compiled locally,
the real stdenv is bootstrapped from stdenvLinuxBoot4, resulting in a gcc
with PGO.  It is pretty hairy, but it might be doable.

Removing PGO from stdenv makes this much simpler and cleaner.

On Mon, Apr 14, 2014 at 4:48 PM, Eelco Dolstra notifications@github.comwrote:

> Unfortunately, Nix/Hydra won't be using ccache any time soon, because it's
> impure (the cache is a global shared variable, i.e. stateful)...
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/445#issuecomment-40373979
> .
