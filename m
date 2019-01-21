From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/make-initrd: Don't derive derivation name from file name
Date: Mon, 21 Jan 2019 22:53:50 +0000
Message-ID: <53991.rc249597703@nixpkgs.nixlore.dev>
In-Reply-To: <53991.patch.b086b342bb5f@nixpkgs.nixlore.dev>
References: <53991@nixpkgs.nixlore.dev> <53991.patch.b086b342bb5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53991#discussion_r249597703
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
> @@ -33,7 +33,10 @@ stdenv.mkDerivation rec {
>    # Note: we don't use closureInfo yet, as that won't build with nix-1.x.
>    # See #36268.
>    exportReferencesGraph =
> -    map (x: [("closure-" + baseNameOf x.symlink) x.object]) contents;
> +    lib.zipListsWith 
> +      (x: i: [("closure-${toString i}") x.object]) 
> +      contents 
> +      (lib.range 0 (lib.length contents - 1));

Another variant - remove only forbidden symbols
```
with builtins; lib.concatStringsSep "-" (filter (x: !(isList x)) 
    (split "[^a-zA-Z0-9_=.?-]+" "autovt@.service"))
```
Allowed char list is based on https://github.com/NixOS/nix/blob/7cc1a2593ebece4df28abc86c8b83f5d14dc23a0/src/libstore/store-api.cc#L85-L101
