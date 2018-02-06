From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Tue, 06 Feb 2018 12:09:58 +0000
Message-ID: <34646.rc166276671@nixpkgs.nixlore.dev>
In-Reply-To: <34646.rc166222772@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev> <34646.rc166222772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#discussion_r166276671
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -965,37 +969,43 @@ self: super: {
>    hledger = overrideCabal super.hledger (drv: {
>      postInstall = ''
>        for i in $(seq 1 9); do
> -        for j in $data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}/*/*.$i $data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}/*/.otherdocs/*.$i; do
> +        for j in $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/*.$i $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/.otherdocs/*.$i; do

Oh, that's what you said, sorry. :-)

I'll do that then.
