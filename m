From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Sun, 11 Sep 2016 19:21:52 +0000
Message-ID: <18506.c246198736@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-246198736
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your points mostly make sense to me, but the real question for me is "who
should be doing what differently". A lot of what you're saying makes sense
in the abstract but I don't know who should be doing those things. We did
have sandboxed builds working well for a long time (it was all I used for a
while, and I did the initial work to make them work) but they broke and I
have far less time now than I did when I first put this whole thing
together. In the absence of me doing all of the above, who makes it happen
and how? Documentation certainly helps but if I had eager Darwin developers
breathing down my neck aching to help fix the stdenv I might allocate more
of my free time to doing that instead of fixing the things myself. Since I
don't, it becomes more of a "I'll do it once I get it simplified so I don't
have to document as much" type deal rather than my #1 priority. If you or
anyone else wants to step up and be the Darwin "taskmaster" in the same way
@domenkozar is for NixOS (knows the system deeply and can keep the various
threads organized), I think that would be a good start, but these sorts of
"abstract nice-to-haves" are just frustrating to me when I see so few other
people stepping up to help with them.
On Sun, Sep 11, 2016 at 15:09 Drew Hess notifications@github.com wrote:

> It's apparent that the port needs more active developers, so ultimately
> the only way to improve the situation is to get them.
> 
> How does the project get more active developers? The obvious way would be
> to make it easier, and more encouraging, for users to ramp their way up to
> becoming contributors. Suggestions on how to do that:
> 
> a) Better documentation on how the OS X stdenv works. As @copumpkin
> https://github.com/copumpkin alludes, trying to fix stdenv issues comes
> with a very steep learning curve. I've tried on several occasions and end
> up getting lost in complexity and multiple layers of tools and variables,
> and there isn't much documentation out there to assist a prospective stdenv
> hacker. For a concrete example of this problem, take a look at the comments
> for #18461 https://github.com/NixOS/nixpkgs/issues/18461 where
> @copumpkin https://github.com/copumpkin and @kirelagin
> https://github.com/kirelagin are trying to fix the libiconv issue; the
> knowledge of why libiconv is being re-exported has been lost/is not easily
> found, even by core developers.
> 
> b) Get support for OS X sandboxed builds over the finish line and actually
> working. Wasn't the whole point of the pure OS X stdenv to isolate us from
> Apple issues such as the ones we're currently experiencing in #18461
> https://github.com/NixOS/nixpkgs/issues/18461 and #17372
> https://github.com/NixOS/nixpkgs/issues/17372? A more robust stdenv
> would mean that stdenv issues came up less often. Sandboxed builds got so
> close to being ready, and if I recall correctly were even recommended at
> one point, but since then, it seems that practically nothing has happened
> on that front. I tried to enable them last night in the hopes of working
> around #18461 https://github.com/NixOS/nixpkgs/issues/18461 and
> couldn't even get the first dependency to build.
> 
> c) Be more responsive to bug reports and patches. Example: I mentioned
> #12863 https://github.com/NixOS/nixpkgs/issues/12863 earlier because
> it's one that I personally reported and submitted a patch for. That was on
> Feb 7 and the issue is _still_ not resolved. The patch I submitted
> literally adds a single linker flag to the build, a flag that is used on
> many other OS X packages in Nix, as well as being known to resolve the
> issue in upstream emacs, so it should not be controversial; yet here we are
> 7 months later and the issue is still open. I don't know how often this
> happens, but if you're asking users to help by becoming developers,
> examples like this one are not encouraging them to do so.
> 
> Speaking from personal experience, things like b) and c) lead to a bit of
> "broken window" syndrome where users of Nix on OS X (and also prospective
> users who are checking out the project to decide whether they want to start
> using it) get the impression that the project is not reliable enough for
> production use on their platform, which is a shame, because when it works,
> it it easily the best package management system for OS X.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-246197993,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAAKP_PeWc7y20wBleP01WZC7fDa8GtLks5qpFHwgaJpZM4J57mR
> .
