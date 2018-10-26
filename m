From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 26 Oct 2018 16:13:16 +0000
Message-ID: <48803.rc228585028@nixpkgs.nixlore.dev>
In-Reply-To: <48803.patch.53a67891ab1f@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.patch.53a67891ab1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r228585028
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
>    setOutputFlags = false; # some aren't supported
>  
>    configureFlags = [
> -    "--with-shared"
> +    (if enableShared then "--with-shared" else "--without-shared")

Can use `lib.withFeature` for this
