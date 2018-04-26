From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 17:43:31 +0000
Message-ID: <39464.rc184475232@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418310@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184475232
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -120,34 +127,47 @@ rec {
>          ]
>        ];
>  
> +      # When cross-compiling checks need to be enabled explicitly via crossAttrs
> +      doCheck' = if stdenv.hostPlatform == stdenv.buildPlatform
> +                 then doCheck
> +                 else attrs.crossAttrs.doCheck or false;

Currently

- no `doCheck` in a derivation means "do the default of config.doCheckByDefault, don't check on cross",
- `doCheck = false` means "broken",
- `doCheck = true` means "not broken on non-cross" (a)

What you propose is

- no `doCheck` in a derivation means "doCheck non-cross",
- `doCheck = false` means "broken",
- `doCheck = true` means "works both on cross and not" (b)

The problem is that

- currently `doCheck = true` means (a) and you want it to mean (b), changing semantics this way in this PR will break things, and I want this PR to break nothing,

> Now yes the doCheck = hostPlatform = buildPlatform; thing is very common, and less of a red flag, so my hope with the issue that once config.doCheckByDefault becomes on by default, those can just be emitted altogether

- I'm not sure we want `config.doCheckByDefault` by default, 2x slowdown is still a lot. It would be ok to set it by default if we make another option like `config.doCheckEvenIfExpensiveByDefault` and mark expensive things like atlas and llvm tests. I would not recommend it to be set by default for all the things, though.

See the new patch.
