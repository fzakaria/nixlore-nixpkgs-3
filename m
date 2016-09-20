From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: improve compiler wrapper
Date: Tue, 20 Sep 2016 06:18:14 +0000
Message-ID: <18739.rc79542222@nixpkgs.nixlore.dev>
In-Reply-To: <18739.rc79402893@nixpkgs.nixlore.dev>
References: <18739@nixpkgs.nixlore.dev> <18739.rc79402893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18739#discussion_r79542222
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -18,44 +18,46 @@ let ccache = stdenv.mkDerivation rec {
> [...]
>      # will end up calling ccache for the given cacheDir
>      links = extraConfig: stdenv.mkDerivation rec {
>        name = "ccache-links";
>        passthru = {
> -        inherit (stdenv.cc) isClang;
> -        inherit (cc) isGNU;
> +        isClang = unwrappedCC.isClang or false;
> +        isGNU = unwrappedCC.isGNU or false;

Because gcc doesn't export `isClang` and vice versa. Ideally this should only copy attributes that are present, but falling back to `false` seems to be safe enough. I also don't think that adding both `isClang` and `isGNU` to every compiler derivation is desirable.
