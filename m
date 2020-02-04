From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Tue, 04 Feb 2020 15:34:55 +0000
Message-ID: <79032.rc374744920@nixpkgs.nixlore.dev>
In-Reply-To: <79032.rc374720107@nixpkgs.nixlore.dev>
References: <79032@nixpkgs.nixlore.dev> <79032.rc374720107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79032#discussion_r374744920
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
> @@ -13,14 +13,19 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
>    nativeBuildInputs = [
>      pkgconfig
>    ];
>  
> +  buildInputs = [
> +    expat mariadb zlib openssl

I should reiterate that I'm not an expert. I don't know exactly why those libraries are needed, but without them configure test for MySQL presence will fail as they are linked there after mariadb.
