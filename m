From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Tue, 16 Jul 2019 19:19:30 +0000
Message-ID: <64936.rc304078462@nixpkgs.nixlore.dev>
In-Reply-To: <64936.rc304070776@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.rc304070776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304078462
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> -    make install PREFIX=$out
> +    make ENABLE_MAN=yes install PREFIX=$out

`placeholder` is builtin inside nix to get the path to an output
