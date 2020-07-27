From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Mon, 27 Jul 2020 20:25:39 +0000
Message-ID: <76794.rc461148481@nixpkgs.nixlore.dev>
In-Reply-To: <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461148481
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -287,7 +287,8 @@ in rec {
>            name = attrs.name or "${attrs.pname}-${attrs.version}";
>  
>            # If the packager hasn't specified `outputsToInstall`, choose a default,
> -          # which is the name of `p.bin or p.out or p`;
> +          # which is the name of `p.bin or p.out or p` along with `p.man` when
> +          # present;
>            # if he has specified it, it will be overridden below in `// meta`.

Since you're editing this, can we remove the unnecessarily gendered pronoun here?
