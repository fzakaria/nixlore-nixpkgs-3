From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:22:01 +0000
Message-ID: <30882.rc152258731@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152258731
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
>    # The build enables -O2 by default for everything else.
>    hardeningDisable = stdenv.lib.optional stdenv.cc.isClang "fortify";
>  
> -  buildInputs = [ libgpgerror ]
> +  nativeBuildInputs = [ buildPackages.stdenv.cc ];
> +  # libgpgerror.dev needed so configure script finds libgpgcrypt-config.

That is odd. Specifying `buildInputs = [ libgpgerror ]` should be exactly equivalent to specifying the `.dev` output. (There is a `chooseDevOutputs` or something mapped over all `buildInputs` etc. in stdenv).
