From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm.elmPackages: Cleanup code
Date: Sun, 29 Sep 2019 11:12:52 +0000
Message-ID: <70011.rc329349582@nixpkgs.nixlore.dev>
In-Reply-To: <70011.patch.48e57cfd5721@nixpkgs.nixlore.dev>
References: <70011@nixpkgs.nixlore.dev> <70011.patch.48e57cfd5721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70011#discussion_r329349582
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -4,20 +4,11 @@
> [...]
> -    };
> -
>    hsPkgs = haskell.packages.ghc865.override {
>      overrides = self: super: with haskell.lib;
>        let elmPkgs = rec {
>              elm = overrideCabal (self.callPackage ./packages/elm.nix { }) (drv: {
>                # sadly with parallelism most of the time breaks compilation
> -              # also compilation is slower with increasing number of cores anyway (Tested on Ryzen 7 and i7)

I've added this comment in past as a note for myself but forgot to remove it. I don't think it's important enough to keep it there.
