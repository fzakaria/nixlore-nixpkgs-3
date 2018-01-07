From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 06:33:18 +0000
Message-ID: <33474.rc160041828@nixpkgs.nixlore.dev>
In-Reply-To: <33474.r87091478@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev> <33474.r87091478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#discussion_r160041828
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -314,7 +314,44 @@ stdenv.mkDerivation ({
>    + stdenv.lib.optionalString (langJava || langGo) ''
>      export lib=$out;
>    ''
> -  ;
> +  + stdenv.lib.optionalString (buildPlatform != hostPlatform)

Let's skip GCC for the moment
