From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:24:11 +0000
Message-ID: <34645.rc166190023@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.fbf41b9ee2b5@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.fbf41b9ee2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166190023
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -314,7 +324,44 @@ stdenv.mkDerivation ({
>    + stdenv.lib.optionalString (langJava || langGo) ''
>      export lib=$out;
>    ''
> -  ;
> +  + stdenv.lib.optionalString (buildPlatform != hostPlatform)

Do we need these? I haven't needed them so far.
