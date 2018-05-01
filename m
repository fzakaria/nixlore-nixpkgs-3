From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Tue, 01 May 2018 14:51:27 +0000
Message-ID: <39683.c385690025@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385690025
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I got carried away and forgot that `Only` in `libOnly` means something different from my memory model, hence I should've used different terms.

What I wanted to say is I want derivations to become monoids. So, I think, `libOnly` should be split into `withBinaries` and `withLib` (or similar), because both are useful. (The rest of the previous comment is ok.)

Then, we can continue from the parent issue on the usage of `.override`s in derivation themselves for specifying features they expect from dependencies. Clearly, derivations with use-flags are monoids (`libOnly` is not a use-flag, while `withLib` and `withBinaries` are).

Hence, when nixpkgs finally implements use-flags we could make packages specify expected features of their dependencies and export that information, and then merge all those requests using `bool any` (see discussion in #37252) monoid (or something more interesting, if we want use-_options_ instead of use-_flags_) and build `pkgs` using that.

E.g., you gather all "use-flag requests" from packages in `systemPackages`, build use-flag specification, supply it to `pkgs`, now you have the perfect package set. Merge some "hydra-use-flags" into there, and now you only rebuild things that hydra didn't build.

Note that the gathering part is exactly isomorphic to `options + config` of NixOS modules, while the rest is exactly isomorphic to monoidal services (see the "Service composition" thread from 2014-12-26 on nix-dev ML by @esoeylemez and #35900).
