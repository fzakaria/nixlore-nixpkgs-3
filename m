From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sat, 07 Jun 2025 14:28:16 +0000
Message-ID: <61575.c2952565012@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2952565012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An entirely different approach would be to.. try to patch musl and add dlopen for libc.a. I think all the problems mentioned in https://www.openwall.com/lists/musl/2012/12/08/4 are about different versions of libraries clashing, but we can control that with Nix!

I looked into this a bit, but it's not like a mostly-functional-dlopen was just stubbed out for static linking or so. This needs considerable upstream effort to implement. Something that has been phrased as "could happen in the future" in various commits in the musl repo. So out of scope for us to just patch in.

> But still, until the main issues above change, glibc is probably not a good foundation for static linking

I see, so glibc does not support static linking on any level and thus they don't even take an effort to stub out dlopen. But that's far from "supporting dlopen for static linking", further away than musl actually. So that option is off the table, too.

This leaves us with the theoretical-sound (remove `libc.so` from static musl build) or the pragmatic approach (accept dynamic linking to `libc.so` for the purpose of dlopen only) for now. I don't consider the status-quo where `libc.so` is provided, but packages are not allowed to use it, acceptable. Removing it will potentially break a lot of packages, though.
