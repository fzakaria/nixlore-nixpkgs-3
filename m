From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Tue, 20 Feb 2018 14:23:05 +0000
Message-ID: <35075.rc169332576@nixpkgs.nixlore.dev>
In-Reply-To: <35075.patch.993f5f82617a@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev> <35075.patch.993f5f82617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#discussion_r169332576
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -108,9 +108,26 @@ let
> [...]
> +  #
> +  #   fetchurl ({
> +  #     meta = { ... };
> +  #     url = throw "unsupported on ${stdenv.system}";
> +  #   } // optionalAttrs (stdenv.system == "x86_64-linux") {
> +  #     url = ...;
> +  #     sha256 = ...;
> +  #   })

I don't think this pattern is necessarily a good thing. A similar result could be achieved with fetchSource as proposed in the other PR:
```nix
let
  meta = { ... };
in
  fetchSource {
    x86_64-linux = fetchurl { url = ...; sha256 = ...; inherit meta; };
    ...
  } stdenv.system
```
