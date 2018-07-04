From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Wed, 04 Jul 2018 12:00:16 +0000
Message-ID: <43017.rc200104352@nixpkgs.nixlore.dev>
In-Reply-To: <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200104352
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -115,68 +118,78 @@ in rec {
>    # Default overrides that are applied to all package sets.
>    packageOverrides = self : super : {};
>  
> -  # Always get compilers from `buildPackages`

Probably I shouldn’t have removed this part.
But I have to admit that I don’t understand the difference between a compiler from `packages` and a compiler from `buildPackages`. I think one from `packages` is expected to run on host and target target, while the one from `buildPackages` is expected to run on build and target host, is that right? In that case, how do we a get a compiler used for `Setup.hs`, i.e. one that both runs on and targets build?
@Ericson2314
