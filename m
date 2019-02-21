From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 18:17:22 +0000
Message-ID: <56110.c466107720@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-466107720
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst

> btw, https://github.com/NixOS/nixpkgs/pull/39580 is nice! Why didn't you want to continue in that way? I've tried it, it

I like the NixOS module part, but I don't like the fact that it creates another set of attributes and mangles them with packages. IMHO that's worse than the current state of random `*Support` and `with*` options intermingled with `null`s.

> With that PR applied I can define an overlay `use.nix`:

Actually, this implementation can be simplified to not require `overrideWithScope` and at the same time made pretty okay metric-wise by not using overlays. See #56158, where I married your code to #56109. (I especially like how `useDefinitions` is an attrset of functions that can do weird stuff, this is cool.) #56158 is now an equivalent to this UI-wise, but simpler. Cool, huh!

Married with modules of #39580 that might be the ultimate solution, IMHO.

@spacefrogg

That's all good valid points.

> From a package implementors point of view, the main concern is, that one has to write the build scripts with the possible use flag combinations in mind. I implemented something like the following locally but never came around to polish it:

I had a similar idea https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370241125 which is a bit more general.

> I don't see any use for the double function idiom.

Well, over new #56158 it doesn't give much, I agree. But, generally, the point of this separation was typing. Separating use flags into a separate argument you "type" them, which means you can do weird stuff with them easily, like easily fuzzing them, for instance.

In any case, looking at the big blob of changes in this PR again I now think that at the very least this implementation shows that `callPackage` needs to be split into `callPackage` (which actually makes a package) and `callWithScope` (or whatever) which just substitutes scope, as those are semantically different things.
