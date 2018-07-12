From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somatic-sniper: init 1.0.5.0
Date: Thu, 12 Jul 2018 11:31:10 +0000
Message-ID: <43403.rc202001471@nixpkgs.nixlore.dev>
In-Reply-To: <43403.patch.cbc2e3735873@nixpkgs.nixlore.dev>
References: <43403@nixpkgs.nixlore.dev> <43403.patch.cbc2e3735873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43403#discussion_r202001471
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/somatic-sniper/default.nix b/pkgs/applications/science/biology/somatic-sniper/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  patches = [ ./somatic-sniper.patch ];
> +
> +  buildInputs = [ cmake zlib ncurses ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The purpose of this program is to identify single nucleotide positions that are different between tumor and normal (or in theory, any two bam files).";

Please use a `description` that conforms to https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
