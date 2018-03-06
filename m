From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 23:13:34 +0000
Message-ID: <28029.rc172692908@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172659478@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172659478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172692908
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -115,6 +115,19 @@ rec {
>          ]
>        ];
>  
> +      defaultHardeningFlags = [
> +        "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow"
> +      ];
> +
> +      hardeningDisable = lib.toList (attrs.hardeningDisable or [ ]);

The reason for this line (and the similar line below) is because I wanted to support the (at least historical) use case of passing a string (e.g. `"all"`) for these arguments, but to simplify logic down below, I wanted to coerce that value to a list.

At some point after I initially submitted this PR, it looks like we made the interface for `mkDerivation` such that `hardeningEnable` & `hardeningDisable` strictly *require* a list, rather than accepting a list *or* string. In light of that, yeah, these lines needn't exist :).
