From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_12: init at go 1.12
Date: Mon, 04 Mar 2019 00:32:55 +0000
Message-ID: <56500.rc261897579@nixpkgs.nixlore.dev>
In-Reply-To: <56500.rc261890089@nixpkgs.nixlore.dev>
References: <56500@nixpkgs.nixlore.dev> <56500.rc261890089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56500#discussion_r261897579
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -31,11 +31,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "golang";
> -    repo = "go";
> -    rev = "go${version}";
> -    sha256 = "08j7ghcy5cs5p4sw5rqi57lzg52lrix8xbxn87y7y9sv6s3wx44n";
> +  src = fetchurl {
> +    url = "https://github.com/golang/go/archive/go${version}.tar.gz";

Good point! I switched it over.
