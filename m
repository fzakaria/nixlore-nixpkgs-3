From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Wed, 29 May 2019 08:46:08 +0000
Message-ID: <61430.rc288456600@nixpkgs.nixlore.dev>
In-Reply-To: <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r288456600
X-GitHub-Login: c0bw3b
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

Isn't this going to be a pain to maintain? The whole patch may need to be reworked for each new version
