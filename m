From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Mon, 23 Dec 2019 12:14:04 +0000
Message-ID: <61430.rc360867619@nixpkgs.nixlore.dev>
In-Reply-To: <61430.rc288456600@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.rc288456600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r360867619
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  buildInputs = [ coreutils gawk zlib boost bzip2 cpio ];
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [ ./no_slash_bin.patch ];

Few days before I noticed this PR I was trying to get blast compiling in my `nur-packages`, I used a very coarse-grained patching https://github.com/pschuprikov/nur-packages/blob/d15609f3442ed4dac23d9d782f78cd734221e5b4/pkgs/bioinf/ncbi_blast/generic.nix#L19-L38. (EDITED: essentially just like in #33961)

@luispedro if you feel that could be a better way to go, I can create a PR against your branch to save your time.
