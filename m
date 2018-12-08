From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: fix missing dependencies
Date: Sat, 08 Dec 2018 13:02:47 +0000
Message-ID: <51534.rc240004315@nixpkgs.nixlore.dev>
In-Reply-To: <51534.patch.8c5251e3c0a6@nixpkgs.nixlore.dev>
References: <51534@nixpkgs.nixlore.dev> <51534.patch.8c5251e3c0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51534#discussion_r240004315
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

This won't fix the issue. Now you have `python` and `perl` available at build time, but that won't help you as they won't be there during runtime. You can test this with something like `nix-shell `pwd` --pure -p bowtie2`.

In order to properly fix the issue I recommend to patch all impure references, e.g. with `substituteInPlace`.
