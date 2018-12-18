From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wine update: 3.20 -> 4.0-rc2
Date: Tue, 18 Dec 2018 18:55:53 +0000
Message-ID: <51341.c448330340@nixpkgs.nixlore.dev>
In-Reply-To: <51341@nixpkgs.nixlore.dev>
References: <51341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51341#issuecomment-448330340
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 18, 2018 at 10:02:44AM -0800, Yegor Timoshenko wrote:

> yegortimoshenko commented on this pull request.
> 
> > @@ -7,10 +7,15 @@
>  
>  with import ./util.nix { inherit lib; };
>  
> +let configureFlags' = configureFlags ++ [ "--disable-tests" ];
> +in
> 
> Can we fix the tests?
>

Do we need 10-20 mb of tests in final derivation and extra 20min of
build? Personally I prefer to split them to own output, optional and
make off by default.


> > @@ -7,10 +7,15 @@
>  
>  with import ./util.nix { inherit lib; };
>  
> +let configureFlags' = configureFlags ++ [ "--disable-tests" ];
> +in
> +
>  stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>    builder = buildScript;
>  }) // rec {
> 
> It would be cleaner to remove `rec` here and set `configureFlags = [ "--disable-tests" ] ++ configureFlags`. 
> 

Agreed, will do.

But anyway, I'd like to postpone this specific commit, until further
investigation -- how tests builds/installed and if we can run them
non-interactively during build time, or not.
