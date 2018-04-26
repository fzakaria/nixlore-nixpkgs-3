From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:56:39 +0000
Message-ID: <39464.rc184442256@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418310@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184442256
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

Honestly, I think we should just move `crossAttrs` merging from whatever file it is now to `mkDerivation`. Having an standard way to override for cross builds in the derivation itself is nice.

And the question of `doCheck = true;` by default in cross builds is a separate issue (as you note in the top of the review).

I imagine the migration path to #33599 do be like this:

- This PR (everything's optional, disabled on cross).
- Many fixes.
- `doInstallCheck = true` by default on non-cross.
- Some more fixes.
- `doCheck = true` by default on non-cross.
- Some more fixes.
- Then the cross questions.
