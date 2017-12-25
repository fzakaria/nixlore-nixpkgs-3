From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Mon, 25 Dec 2017 23:47:23 +0000
Message-ID: <33057.c353896175@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-353896175
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> functions that modify data structures take structures as the last argument (because you commonly have to curry them)

This is true of basic functions in functional programming, but easy currying is not the ultimate merit of a function.  Agreement of the name with the order of arguments is more important.  Moreover, often currying is more confusing than useful, especially if the number of arguments is large, such as in your 5 argument version of `extendDerivation`, and it imposes the argument order that hinders reading in the typical non-carried case.

> But I'd rather add a function that covers all the use cases I can come up with, than introduce copy-paste later

You don't have to choose between these two alternatives.  It is bad to copy and paste (not always), but it is also bad to support imaginary use cases at the cost of additional complexity of mysterious features that make one question "what is this for? where is it used? oh, it is not?".  It is better to abstract and generalize as necessary and in a way supported by existing (or just written) code.

> `customization.nix` has copious amounts of copy-paste already, just look at the code there, like all the functions that modify outputs follow the same pattern, I would just generalize-rewrite half the functions there if I weren't sure it would cause the usual amounts of bikeshedding

In `customization.nix` only `addPassthru` and `hydraJob` modify outputs, and they seem dissimilar enough to be kept separate.  If your generalization would increase both the line count and the effort to understand concrete uses, it will have negative value even if it decreased copy-paste.
