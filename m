From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Wed, 18 Dec 2019 11:07:00 +0000
Message-ID: <75799.rc359284290@nixpkgs.nixlore.dev>
In-Reply-To: <75799.rc358711629@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.rc358711629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r359284290
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
> @@ -28,10 +28,27 @@ stdenv.mkDerivation rec {
> [...]
> +  postCheck = ''
> +    perl -Iextras/swig extras/swig/testmod.pl
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/${perl.libPrefix}
> +    install -m644 extras/swig/highlight.{so,pm} $out/${perl.libPrefix}
> +    make -C extras/swig clean # Clean up intermediate files.

You would think so, but [no](https://gitlab.com/saalen/highlight/blob/02e56d68538aeba4ed4216debf5ab60f91413bdd/makefile#L111).
