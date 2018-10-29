From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Mon, 29 Oct 2018 16:54:50 +0000
Message-ID: <49398.rc229011523@nixpkgs.nixlore.dev>
In-Reply-To: <49398.patch.1f7fc09176dc@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev> <49398.patch.1f7fc09176dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#discussion_r229011523
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -78,6 +82,10 @@ rec {
>  
>      , ... } @ attrs:
>  
> +    # Check that the name is consistent with pname and version:
> +    assert lib.lists.all (name: builtins.hasAttr name attrs) ["name" "pname" "version"]
> +      -> lib.strings.hasSuffix "${attrs.pname}-${attrs.version}" attrs.name;

Are you sure this is the way to go?

I think not allowing both `pname` & `version` and `name` would lead to less confusion.

Also, use `lib.assertMsg` for this to add an error message.
