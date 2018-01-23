From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] misc minor cross fixups from @bgamari
Date: Tue, 23 Jan 2018 00:54:03 +0000
Message-ID: <34173.rc163116595@nixpkgs.nixlore.dev>
In-Reply-To: <34173.patch.16b6e5a45295@nixpkgs.nixlore.dev>
References: <34173@nixpkgs.nixlore.dev> <34173.patch.16b6e5a45295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34173#discussion_r163116595
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ findXMLCatalogs ];
>  
>    # TODO move cryptoSupport as last flag, when upgrading libxslt
> -  configureFlags = optional (!cryptoSupport) "--without-crypto" ++ [
> +  configureFlags = []
> +    ++ optional (buildPlatform != hostPlatform) "--with-libxml-prefix=${libxml2.dev}"
> +    ++ optional (!cryptoSupport) "--without-crypto"

We might as well put these on the end for the nice `= [` idiomatic line since we're mass rebuilding today anyways.
