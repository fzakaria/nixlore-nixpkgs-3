From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/make-initrd: Don't derive derivation name from file name
Date: Wed, 20 Feb 2019 07:09:34 +0000
Message-ID: <53991.rc258355811@nixpkgs.nixlore.dev>
In-Reply-To: <53991.rc249597703@nixpkgs.nixlore.dev>
References: <53991@nixpkgs.nixlore.dev> <53991.rc249597703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53991#discussion_r258355811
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

ok, maybe then include both - censored name + int number? As of now I think this can be merged, however I don't know, maybe human-readable name was used for debugging.
