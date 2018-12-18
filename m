From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] squirrel-sql: 3.8.1 -> 3.9.0
Date: Tue, 18 Dec 2018 10:46:39 +0000
Message-ID: <52029.rc242487818@nixpkgs.nixlore.dev>
In-Reply-To: <52029.patch.453cd1759568@nixpkgs.nixlore.dev>
References: <52029@nixpkgs.nixlore.dev> <52029.patch.453cd1759568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52029#discussion_r242487818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
> @@ -14,20 +14,25 @@ in stdenv.mkDerivation rec {
>      sha256 = "0b16l7p7klagxnwkx2az4mbyd35kv4aj8xxbwm27pp3spz9dk8m0";
>    };
>  
> -  buildInputs = [
> -    jre makeWrapper stdenv unzip
> -  ];
> +  nativeBuildInputs = [ makeWrapper unzip ];
> +  buildInputs = [ jre stdenv ];

having `stdenv` there does not serve a purpose.
