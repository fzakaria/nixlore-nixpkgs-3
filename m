From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt4: Fix Darwin build
Date: Mon, 09 Oct 2017 15:54:59 +0000
Message-ID: <30238.rc143509153@nixpkgs.nixlore.dev>
In-Reply-To: <30238.patch.0aa6d90845a4@nixpkgs.nixlore.dev>
References: <30238@nixpkgs.nixlore.dev> <30238.patch.0aa6d90845a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30238#discussion_r143509153
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -183,10 +183,36 @@ stdenv.mkDerivation rec {
>      sed -i 's/^\(LIBS[[:space:]]*=.*$\)/\1 -lobjc/' ./src/corelib/Makefile.Release
>    '';
>  
> -  postInstall =
> -    ''
> +  installPhase = optionalString stdenv.isDarwin ''

There should be a `runHook preInstall` here.

Similarly for `postInstall` at the end.
