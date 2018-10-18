From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 18 Oct 2018 11:01:04 +0000
Message-ID: <48638.rc226260898@nixpkgs.nixlore.dev>
In-Reply-To: <48638.rc226090835@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.rc226090835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226260898
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
> @@ -17,9 +17,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "iODBC driver manager";
>      homepage = http://www.iodbc.org;
> -    platforms = stdenv.lib.platforms.unix;
> +    platforms = platforms.unix;
> +    license = licenses.bsd3;

No we don't _need_ it per se but the fact that we have a list for `meta.license` allows us to expose both to Nix/NixOS users and let them choose which one suits their requirements.
And I think this is what might be intended upstream with a dual licensing.
