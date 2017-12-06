From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: Simplify configure flags
Date: Wed, 06 Dec 2017 17:29:09 +0000
Message-ID: <32361.c349714241@nixpkgs.nixlore.dev>
In-Reply-To: <32361@nixpkgs.nixlore.dev>
References: <32361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32361#issuecomment-349714241
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, I didn't mean bisection so much as what one does after.

From https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk I already know what went wrong when. I'm trying to make changes to working commits such that they keep  working, and when with later commits, they are less broken.

In this case, I'm mostly simplifying things, but through that method I know the change is valid. Next up, I have some changes to `builder.sh` that actually fix things, which I'll want to likewise repeatedly merge against these merge commits.

Back to the bisecting part, if my new fix doesn't fix all of the new merge commits, I can see roughly where some thing went wrong. I can also bisect the original history, merging the bisect commits with the most recent merge commit for a sort of virtual linear history.

That's all quite complex. Probably the simplest way to look at it is I'm trying to make there be at least one path on the history with no regressions. I'm breaking off chunks of history to get to the present while fixing any breakage along the way.
