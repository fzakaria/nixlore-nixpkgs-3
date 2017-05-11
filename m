From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/htslib 1.4
Date: Thu, 11 May 2017 06:06:18 +0000
Message-ID: <25594.rc115910483@nixpkgs.nixlore.dev>
In-Reply-To: <25594.patch.8d1bebf83c5f@nixpkgs.nixlore.dev>
References: <25594@nixpkgs.nixlore.dev> <25594.patch.8d1bebf83c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25594#discussion_r115910483
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bcftools/default.nix b/pkgs/applications/science/biology/bcftools/default.nix
> @@ -1,16 +1,17 @@
> [...]
> -    url = "https://github.com/samtools/${pname}/releases/download/${version}/${name}.tar.bz2";
> -    sha256 = "095ry68vmz9q5s1scjsa698dhgyvgw5aicz24c19iwfbai07mhqj";
> +    url = "https://github.com/samtools/bcftools/releases/download/${major}/bcftools-${major}.tar.bz2";
> +    sha256 = "0k93mq3lf73dch81p4zxi0bdll567acxfa81qzbzkqflgsjb1ccg";
>    };
>  
> -  buildInputs = [ zlib ];
> +  buildInputs = [ zlib bzip2 lzma perl ];

I added perl here, since there was a perl script in bin/.
