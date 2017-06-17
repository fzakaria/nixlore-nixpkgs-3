From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Fix various setuid/setgid permissions fallout
Date: Sat, 17 Jun 2017 11:19:56 +0000
Message-ID: <26628.rc122566736@nixpkgs.nixlore.dev>
In-Reply-To: <26628.patch.794a4a5ce58d@nixpkgs.nixlore.dev>
References: <26628@nixpkgs.nixlore.dev> <26628.patch.794a4a5ce58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26628#discussion_r122566736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xsokoban/default.nix b/pkgs/games/xsokoban/default.nix
> @@ -15,14 +15,18 @@ stdenv.mkDerivation rec {
> [...]
>      sed -e 's/getline/my_getline/' -i score.c
> 
>      chmod a+rw config.h
>      cat >>config.h <<EOF
>      #define HERE "@nixos-packaged"
>      #define WWW 0
> -    #define OWNER "'$(whoami)'"
> +    #define OWNER "$(whoami)"

Running `whoami` isn't a good idea at all, is it's an attempt for non-determinism.
