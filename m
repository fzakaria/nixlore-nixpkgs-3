From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Wed, 29 Apr 2020 03:46:29 +0000
Message-ID: <81366.c620974345@nixpkgs.nixlore.dev>
In-Reply-To: <81366@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#issuecomment-620974345
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I force-pushed another version, with the patch separated into a file.
>   Also, I made a PR upstream: SystemRage/py-kms#66 . I couldn't use this PR
>   here, though, because the patch is different (the affected lines changed
>   in upstream's master).

Please add a comment to default.nix above the patch where you reference the upstream issue. It makes it nicer for the next person who looks at this.

>   @peterhoeg What you write makes perfect sense. However, what is the
>   rationale for not inlining patches? (Just curious.)

I don't know if there is an official set of reasons, but my reasoning has always been as follows:

1. we stick to upstream as much as possible so patches are meant to be short-lived and ideally reside completely outside of nixpkgs because they are already PRs/MRs tracking an upstream issue.

2. if we need to carry the patch(es) ourselves, leave it in a separate file to minimize the noise in the main nix expression. A change that simply drops a line from default.nix and removes an external file makes for a nicer commit history compared to one that adds and removes 50 lines inside the main nix expression.

3. a shorter file is just easier to grok and when reading the main nix expression the patch doesn't add anything to the understanding whereas a single line that says `patches = [ ./log-to-current-directory-by-default.patch ];` very clearly conveys what is going on here.
