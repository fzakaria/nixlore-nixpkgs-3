From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 10:31:16 +0000
Message-ID: <61575.c3159331980@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3159331980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this is a huge waste of space? You would immediately double the size of a system, unless perhaps you store the static libraries in a different output.

Yes, that's precisely the idea as mentioned in the comment that I cited.

More concretely, I'm thinking:
- Build all packages with static and dynamic libraries.
- Either put all `.a` in the -dev output or create an entirely separate output for these.
- Have a `.static` passthru on each package which builds *this package* with static linking.
- When you use `.static` you'd still use the same, already-built dependencies, just different outputs of these.

TLDR: Instead of `pkgsStatic` have `<pkg>.static`.

> The plan has always been turning cross-compilation by default, so actual cross-compilation will improve dramatically. See [#87909](https://github.com/NixOS/nixpkgs/pull/87909)

Yes, and that's a good thing to do. But it's orthogonal to this issue / my proposal.

Static vs dynamic is just not the same as native vs cross. So it doesn't matter whether you build "cross by default" or not, at least not when considering static vs. dynamic. Consider this: You can only build "native" **or** "cross". But you can build static **and** dynamic at the same time.

The whole software world considers static/dynamic linking and native/cross-compiling two distinct things, as can be seen in virtually every build system. I mean... what could go wrong if we just redefine things for us in nixpkgs and consider all of that cross-compiling? Yes...

> On Matrix we recently had the idea of fixing this by setting the vendor component of a triple differently whenever Nixpkgs platforms differ. Initial experiments suggest it would solve this problem.

While I'd still be skeptical about how well these would be supported by all the compilers / toolchains, I'd like to be proven wrong on this. However, this would only solve *some* of the problems mentioned above, not all.

> You seem to be mostly talking about libraries? I'm fine with changing norms so that we encourage building both shared and static libraries by default, but that doesn't address the need for static executables, which is the ultimate reason people tend to want to use pkgsStatic.

See my more concrete proposal above. I think building all these libraries by default and doing `<pkg>.static` would solve almost all needs for static packages. Somebody building a fully static NixOS system is probably rather rare - but could be achieved by re-implementing `pkgsStatic` as some kind of "overlay" that maps each package to its `<pkg>.static` variant.

Another nice property of this approach: It would be possible to easily *mix* statically and dynamically linked packages, e.g. via overrides. This could be very useful for CI, when I can use *some* of the tools I need as statically linked, but still use dynamically linked packages where they don't support static linking reasonably. This can still reduce closure size big-time.

Edit: Another thing that is supported here in principle: Partially statically linked executables. Some dependencies could be statically linked, others dynamically. Depending on how much support there is - for example see the discussion upthread about shared modules. This can often already give *some* of the benefits of static linking, for example reducing closure size etc. - this combo is currently not possible.
