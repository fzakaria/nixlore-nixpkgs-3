From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP lib: Better extensible attrsets
Date: Thu, 06 Dec 2018 22:57:08 +0000
Message-ID: <51213.c445060732@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213#issuecomment-445060732
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @ElvishJerricco and @angerman in particular are doing some cool work with next-gen Haskell infra using the NixOS module system. A wonderful yet realistic sequence of events to me looks like:

1. Merge cleaned up version of this
2. Get everything in nixpkgs using nested `self: super: { .. }` package sets / overriding
4. New Haskell stuff done with NixOS modules, possible extended modules
5. Use @Profpatsch's type checker work to separate merging / checking aspects of module system
6. Use Module system instead of `self: super: { .. }` package sets.
7. Deal with any remaining `callPackage` and friends (e.g. make that compat layer) (Your older stuff / @nbp SOS).
8. NixOS + Nixpkgs all uses improved module system (maybe with some deprecated layers)
9. Some static typing stuff is finally ready?
10. Enshrine everything with new syntax.
