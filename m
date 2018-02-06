From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Tue, 06 Feb 2018 08:47:20 +0000
Message-ID: <34646.rc166220697@nixpkgs.nixlore.dev>
In-Reply-To: <34646.rc166183359@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev> <34646.rc166183359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#discussion_r166220697
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -965,37 +969,43 @@ self: super: {
> [...]
> +        for j in $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/*.$i $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/.otherdocs/*.$i; do
>            mkdir -p $out/share/man/man$i
>            cp $j $out/share/man/man$i/
>          done
>        done
> -      mkdir $out/share/info
> -      cp $data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}/*/*.info $out/share/info/
> +      for i in $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/*.info; do

Just lazily copied the loop above to avoid creating the directory unless necessary, but yeah, we should expect the dirs to be there, so I'll simplify both the pre-existing thing and my change. Thanks for the feedback!
