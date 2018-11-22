From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: implement `setPrio`
Date: Thu, 22 Nov 2018 08:17:19 +0000
Message-ID: <50561.rc235632830@nixpkgs.nixlore.dev>
In-Reply-To: <50561.rc234434773@nixpkgs.nixlore.dev>
References: <50561@nixpkgs.nixlore.dev> <50561.rc234434773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50561#discussion_r235632830
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -41,16 +41,18 @@ rec {
> [...]
> -  /* Apply a function to each derivation and only to derivations in an attrset
> +  /* Apply a function to each derivation and only to derivations in an attrset.
>    */
>    mapDerivationAttrset = f: set: lib.mapAttrs (name: pkg: if lib.isDerivation pkg then (f pkg) else pkg) set;
>  
> +  /* Set the nix-env priority of the package.
> +  */
> +  setPrio = priority: drv: addMetaAttrs { inherit priority; } drv;

I think this is a no-op readability change; do you think exposing implementation is better?

(for example, if there are other frequent `meta` overrides, improving visibility of `addMetaAttrs` could be indeed useful)
