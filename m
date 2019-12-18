From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: fix broken build
Date: Wed, 18 Dec 2019 20:49:55 +0000
Message-ID: <75865.rc359561969@nixpkgs.nixlore.dev>
In-Reply-To: <75865.patch.0b15fc6e99c1@nixpkgs.nixlore.dev>
References: <75865@nixpkgs.nixlore.dev> <75865.patch.0b15fc6e99c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75865#discussion_r359561969
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dyndns/cfdyndns/default.nix b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
> @@ -8,13 +8,13 @@ buildRustPackage rec {
> [...]
> +    sha256 = "1q6mm586vn2928fb567yi09d0iclw2b51xh2kdzawzi2qpgc2vhs";
>    };
>  
> -  cargoSha256 = "1d7jpffkw2m2v37bfdqsl9sqwsl19cgglpa00lwy4ih09kzbc2n9";
> +  cargoSha256 = "0xa8w792rsyj1pb6i1rxsn2b1wk4bdm0kmbfhq7yzndfngbrapss";
>  
> -  buildInputs = [ makeWrapper openssl ];
> +  buildInputs = [ makeWrapper openssl pkg-config];

I'm finding it unlikely `makeWrapper` and `pkg-config` are runtime dependencies
Can you put these in `nativeBuildInputs`.
