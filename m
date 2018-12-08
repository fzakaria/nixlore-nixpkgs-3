From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: fix missing dependencies
Date: Sat, 08 Dec 2018 18:38:55 +0000
Message-ID: <51534.rc240012809@nixpkgs.nixlore.dev>
In-Reply-To: <51534.rc240004315@nixpkgs.nixlore.dev>
References: <51534@nixpkgs.nixlore.dev> <51534.rc240004315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51534#discussion_r240012809
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bowtie2/default.nix b/pkgs/applications/science/biology/bowtie2/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1zl3cf327y2p7p03cavymbh7b00djc7lncfaqih33n96iy9q8ibp";
>    };
>  
> -  buildInputs = [ zlib tbb ];
> +  buildInputs = [ zlib tbb python perl ];

I checked it out and tested it with the command I posted above and it broken as it couldn't find `perl`.
