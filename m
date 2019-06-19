From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Wed, 19 Jun 2019 18:31:35 +0000
Message-ID: <63494.rc295444783@nixpkgs.nixlore.dev>
In-Reply-To: <63494.rc295435643@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.rc295435643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r295444783
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/with_provers.nix b/pkgs/applications/science/logic/why3/with_provers.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, makeWrapper, why3 }:
> +solvers:

The way I was thinking of it is that this produces the function that you call later. So I can say
```shell
nix-env -i $(nix-build -E "with import <nixpkgs> {}; why3WithProvers [alt-ergo coq cvc4 metis spass yices z3]")
```
What I have now works for that. I feel like `solvers` shouldn't be an ordinary argument in the attrset because it isn't really a dependency of a derivation, it's wrapping up some derivations. I was trying to emulate `ghc.withPackages` or `python.withPackages`. Do you think it would be better to include it as an argument in the attrset?
