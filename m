From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: Simplify configure flags
Date: Wed, 06 Dec 2017 11:13:14 +0000
Message-ID: <32361.c349608643@nixpkgs.nixlore.dev>
In-Reply-To: <32361@nixpkgs.nixlore.dev>
References: <32361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32361#issuecomment-349608643
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain why changing env vars does not rebuild anything?

Ah, because it only affects cross builds.

> The history is intentionally complicated; it will assist me with bisecting various cross related regressions (especially the build != host == target GCC builds).

I'm not sure it will. Bisection with `git bisect run` between the base revision of this PR and the future master will be impractical after a few merges of staging into master. Manual bisection with `git bisect good/bad` does not seem to benefit from this PR: you are better off either with tagging the milestone revisions (8f970d09fe8e895b6bb7dbf52f80411a45504b19 198dceccbe5414a5fd72ca83624c0cc715db1aad 71186e73455a4e06e96a31da34b76f84e545ba1f ab77a6bb1e7d2ff475210ad392f1a9bd1bb6ba3a 703a9f93c1254f7bdf0350ca0462de0d78033c62) as `cross1` .. `cross5`, or with keeping the merges of these revisions in a private branch.
