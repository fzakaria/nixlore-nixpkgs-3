From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Tue, 30 Oct 2018 13:45:19 +0000
Message-ID: <49398.rc229310753@nixpkgs.nixlore.dev>
In-Reply-To: <49398.rc229245455@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev> <49398.rc229245455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#discussion_r229310753
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -78,6 +82,12 @@ rec {
>  
>      , ... } @ attrs:
>  
> +    # Check that the name is consistent with pname and version:
> +    assert lib.assertMsg
> +      (lib.lists.all (name: builtins.hasAttr name attrs) ["name" "pname" "version"]
> +        -> lib.strings.hasSuffix "${attrs.pname}-${attrs.version}" attrs.name)
> +      "mkDerivation: `name` must be consistent with `pname-version`";

Solved in 1f7fc09
