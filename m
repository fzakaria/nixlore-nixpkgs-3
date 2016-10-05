From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crafty: 23.4 -> 25.0.1 (and: fix the build, remove obsolete options)
Date: Wed, 05 Oct 2016 15:06:23 +0000
Message-ID: <19229.c251702420@nixpkgs.nixlore.dev>
In-Reply-To: <19229@nixpkgs.nixlore.dev>
References: <19229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19229#issuecomment-251702420
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't know how to build this for Mac. make darwin, however, doesn't
seem to exist any longer so the only sure thing is that it won't build for
it if we keep it.

If someone can check how to build this for mac I will be glad to extend the
patch

On 5 October 2016 at 13:42, Jörg Thalheim notifications@github.com wrote:

> ## _@Mic92_ commented on this pull request.
> 
> In pkgs/games/crafty/default.nix
> https://github.com/NixOS/nixpkgs/pull/19229#pullrequestreview-2894803:
> 
> >    buildInputs = [ unzip ];
> -  buildPhase =
> -    if stdenv.isDarwin
> -    then "make darwin"
> -    else if stdenv.isLinux
> -           then "make linux-amd64"
> -           else "make";
> -  unpackPhase = ''
> -    mkdir "craftysrc"
> -    unzip $src -d craftysrc
> -    gunzip -c $startPgn > "craftysrc/start.pgn"
> -  '';
>   +
> -  buildPhase = ''
> -    cd craftysrc
> -    make unix-gcc
> 
> so the assumption that this line build on both platforms?
> 
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19229#pullrequestreview-2894803,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAGktwhzq2fgu2ARgtYsRq0UqMvgAUxaks5qw40LgaJpZM4KN-k6
> .

## 

Samuel
