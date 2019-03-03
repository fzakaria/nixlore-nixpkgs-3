From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_12: init at go 1.12
Date: Sun, 03 Mar 2019 22:08:12 +0000
Message-ID: <56500.rc261890089@nixpkgs.nixlore.dev>
In-Reply-To: <56500.patch.252376c617aa@nixpkgs.nixlore.dev>
References: <56500@nixpkgs.nixlore.dev> <56500.patch.252376c617aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56500#discussion_r261890089
X-GitHub-Login: Mic92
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

I would say just use `https://dl.google.com/go/go1.12.src.tar.gz` instead. It is the official source anyway and release archives should not be regenerated.
