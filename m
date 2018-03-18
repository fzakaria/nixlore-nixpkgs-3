From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sun, 18 Mar 2018 07:38:12 +0000
Message-ID: <30429.rc175280113@nixpkgs.nixlore.dev>
In-Reply-To: <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r175280113
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -18,11 +26,21 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional (qtbase != null) qtbase;
>  
> -  nativeBuildInputs = [ pkgconfig gnupg ];
> +  nativeBuildInputs = [ file pkgconfig gnupg autoreconfHook git texinfo5 ]
> +  ++ lib.optionals withPython [ python swig2 which ];
> +
> +  preConfigure = ''
> +    ./autogen.sh

is this needed with the `autoreconfHook`?
