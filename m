From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 28 Oct 2016 13:15:05 +0000
Message-ID: <17428.c256917092@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-256917092
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus in order to find a solution to `lti` I [made a commit](https://github.com/FRidh/nixpkgs/commit/75c2ae7b0df250191b7a37bc001ec3eb50b497cb) that uses the fixed-point combinator without any additional changes. Thinking about it, I don't think it is possible to override the package set like you did. 

I had a look at the Haskell package set for a solution. Like in `all-packages.nix` each expression is a function with all dependencies as arguments (see [`hackage-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/hackage-packages.nix)). That way, just overriding the function can give you a derivation with say a different version of a dependency. Furthermore, the derivations are given an attribute [`overrideScope`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/default.nix#L49), which allows you to evaluate all packages with a different version of a dependency.

This we should be able to get working with `python-packages.nix` as well. Adding a function definition to each expression is going to take a lot of time, although maybe we could use the ellipsis. I don't plan to work on this anymore anytime soon so I am closing this.
