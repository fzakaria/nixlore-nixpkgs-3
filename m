From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/make-initrd: Don't derive derivation name from file name
Date: Sun, 10 Feb 2019 20:41:53 +0000
Message-ID: <53991.rc255354668@nixpkgs.nixlore.dev>
In-Reply-To: <53991.rc249597703@nixpkgs.nixlore.dev>
References: <53991@nixpkgs.nixlore.dev> <53991.rc249597703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53991#discussion_r255354668
X-GitHub-Login: arianvp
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

that would potentially cause collisions.  the enumerator makes sure each name is unique
