From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: fix missing dependencies
Date: Sun, 09 Dec 2018 23:32:09 +0000
Message-ID: <51534.rc240059315@nixpkgs.nixlore.dev>
In-Reply-To: <51534.rc240004315@nixpkgs.nixlore.dev>
References: <51534@nixpkgs.nixlore.dev> <51534.rc240004315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51534#discussion_r240059315
X-GitHub-Login: jbedo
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

Just a bit reluctant to reimplement the shebang patching, better to use the mechanisms that are already there.
