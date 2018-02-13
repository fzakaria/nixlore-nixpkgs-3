From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 19:03:26 +0000
Message-ID: <34645.rc167967841@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc167963112@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc167963112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167967841
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -11,17 +11,20 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://raw.githubusercontent.com/mxe/mxe/e1d4c144ee1994f70f86cf7fd8168fe69bd629c6/src/bfd-1-disable-subdir-doc.patch";
> +      sha256 = "0pzb3i74d1r7lhjan376h59a7kirw15j7swwm8pz3zy9lkdqkj6q";
> +    })
>    ];
>  
>    # We just want to build libbfd
> -  postPatch = ''
> +  postAutoreconf = ''

Hmm I'll look into this.  FWIW the update hook is recursive: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh .

And unpacking binutils it appears `config.guess` and `config.sub` are at the top-level, not in the `bfd` directory, which is why it's important for the update to happen at the top-level.

(FWIW the problem this fixes is configure complaining it doesn't recognize the platform)

I think what we'd ideally do is this:

* update hook runs at top-level, first
* autoreconf happens, in bfd directory

It appears the hooks are both added to `preConfigurePhases`, with the update happening *after* autoreconf which is unfortunate.  Lemme see..
