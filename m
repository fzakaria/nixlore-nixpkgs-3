From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell package set configuration clean-up
Date: Mon, 08 Jan 2018 10:40:21 +0000
Message-ID: <33588.rc160112762@nixpkgs.nixlore.dev>
In-Reply-To: <33588.patch.a0d34803a06c@nixpkgs.nixlore.dev>
References: <33588@nixpkgs.nixlore.dev> <33588.patch.a0d34803a06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33588#discussion_r160112762
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -49,7 +49,10 @@ self: super: {
>    Dust-crypto = dontCheck super.Dust-crypto;
>    hasql-postgres = dontCheck super.hasql-postgres;
>    hspec = super.hspec.override { stringbuilder = dontCheck self.stringbuilder; };
> -  hspec-core = super.hspec-core.override { silently = dontCheck super.silently; temporary = dontCheck super.temporary; };
> +  hspec-core = dontCheck (super.hspec-core.override { silently = dontCheck self.silently; });

This change doesn't look right. The original version did run the `hspec-core` test suite and it needed special untested variants of some dependencies to accomplish that without creating an infinite loop during evaluation. The new code does not run test suite, however, and therefore it won't need the untested version of `silently`. I would suggest to either (a) enable tests of `hspec-core` (which is what I'd prefer) or (b) to remove the override that passes a special version of `silently`.
