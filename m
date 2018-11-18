From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: implement `setPrio`
Date: Sun, 18 Nov 2018 09:17:35 +0000
Message-ID: <50561.rc234434773@nixpkgs.nixlore.dev>
In-Reply-To: <50561.patch.1b3629ef3491@nixpkgs.nixlore.dev>
References: <50561@nixpkgs.nixlore.dev> <50561.patch.1b3629ef3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50561#discussion_r234434773
X-GitHub-Login: Mic92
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

is this not basically the same as?

```
addMetaAttrs { priority = 10; } drv;
```
