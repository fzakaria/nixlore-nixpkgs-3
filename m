From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Mon, 29 Jan 2018 16:57:57 +0000
Message-ID: <30429.rc164493961@nixpkgs.nixlore.dev>
In-Reply-To: <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r164493961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -18,10 +24,15 @@ stdenv.mkDerivation rec {
>      [ libgpgerror glib libassuan pth ]
>      ++ lib.optional (qtbase != null) qtbase;
>  
> -  nativeBuildInputs = [ pkgconfig gnupg ];
> +  nativeBuildInputs = [ pkgconfig gnupg autoreconfHook git texinfo5 ];
> +
> +  preConfigure = ''
> +    ./autogen.sh

autoreconfHook?
