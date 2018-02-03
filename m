From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sat, 03 Feb 2018 10:56:37 +0000
Message-ID: <34363.rc165811566@nixpkgs.nixlore.dev>
In-Reply-To: <34363.patch.3ebcec0f5e16@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev> <34363.patch.3ebcec0f5e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#discussion_r165811566
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -461,690 +456,1053 @@ rec {
> [...]
> +        memchr_1_0_2.default = true;
> +      })
> +    )
> +    [ memchr_1_0_2_features ]);
> +  ansi_term_0_10_2 = { features?(ansi_term_0_10_2_features {}) }: ansi_term_0_10_2_ {};
> +  ansi_term_0_10_2_features = f:
> +    builtins.deepSeq f (lib.lists.foldl' (features: fun: fun features)
> +      (lib.attrsets.recursiveUpdate f (rec {

Can this whole thing become a new function instead of pasting this for every crate?

```
builtins.deepSeq f (lib.lists.foldl' (features: fun: fun features) (lib.attrsets.recursiveUpdate f)
```
