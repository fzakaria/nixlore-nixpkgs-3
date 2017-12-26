From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Tue, 26 Dec 2017 09:00:05 +0000
Message-ID: <33057.c353941826@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-353941826
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> functions that modify data structures take structures as the last argument (because you commonly have to curry them)
>
> This is true of basic functions in functional programming, but easy currying is not the ultimate merit of a function.

Oh, come on, look at the new patch, 3 out of four uses of `addPassthru` in nixpkgs actually benefit from currying.

> Agreement of the name with the order of arguments is more important.

Indeed, which is why I fixed `addPassthru` in the new patch to follow the convention used by all other functions modifying data.

> Moreover, often currying is more confusing than useful, especially if the number of arguments is large, such as in your 5 argument version of `extendDerivation`, and it imposes the argument order that hinders reading in the typical non-carried case.

I don't see how "the last argument is always the thing you modify" can be confusing. Its a common convention. `addPassthru` was confusing to me before the fix.

>> But I'd rather add a function that covers all the use cases I can come up with, than introduce copy-paste later
>
> You don't have to choose between these two alternatives.  It is bad to copy and paste (not always), but it is also bad to support imaginary use cases at the cost of additional complexity of mysterious features that make one question "what is this for? where is it used? oh, it is not?". It is better to abstract and generalize as necessary and in a way supported by existing (or just written) code.

All that "complexity" you're bikeshedding about here is one beta-reduction per argument. I fail to see how this counts as "complexity".

But, whatever, if other people agree with you, I can remove `f d o` with a patch that I will revert as soon as I go back to patching check-meta.

> In `customization.nix` only `addPassthru` and `hydraJob` modify outputs, and they seem dissimilar enough to be kept separate.

"Walk outputs and modify them with a function" part looks similar enough to me. But, well, whatever.
