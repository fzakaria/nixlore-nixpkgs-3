From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Add enableBootLibPIC option.
Date: Wed, 27 Sep 2017 11:39:01 +0000
Message-ID: <29829.c332493858@nixpkgs.nixlore.dev>
In-Reply-To: <29829@nixpkgs.nixlore.dev>
References: <29829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29829#issuecomment-332493858
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems there are fewer people building libraries this way than I
thought. This is really handy in a commercial setting where it's often
necessary to deliver Haskell code to another team working in a different
language, or that needs to be called from a larger system.

Perhaps you'd consider a function like ghcWithPICPackages; right now only
Stack makes it reasonably easy to build a package with specific GHC options
set on the whole transitive dependency closure (except for the wired-in
packages, hence the need for something like what's proposed here). It's not
clear to me how to write such a thing, since (as far as I understand)
ghc-pkg can't be used to swap out builtin_rts or ghc-prim.

Maybe GHC itself would consider making it possible to build this way with a
single option set in build.mk, and perhaps that would make it more
palatable to add such an option to these derivations.
On Wed, Sep 27, 2017 at 1:24 AM Peter Simons <notifications@github.com>
wrote:

> *@peti* commented on this pull request.
>
> This seems like such a niche use-case that I don't want to support it in
> Nixpkgs, really, especially considering the fact that the patches are so
> long and repetitive and error-prone. IMHO, users who want this feature
> should implement it in their local setup by way of override. Also, I
> don't believe that we would ever offer a binary cache for any package sets
> with that feature enabled.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/29829#pullrequestreview-65447193>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABP-u4RiG8FEln6gl_YwOqPPZqiC9Zcsks5smfgQgaJpZM4PlHSC>
> .
>
