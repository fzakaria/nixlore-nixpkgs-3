From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Tue, 06 Feb 2018 08:56:03 +0000
Message-ID: <34646.rc166222772@nixpkgs.nixlore.dev>
In-Reply-To: <34646.patch.cc2c594a9bfb@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev> <34646.patch.cc2c594a9bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#discussion_r166222772
X-GitHub-Login: peti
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

I suppose it's easier to replace the system identifier bit by pattern matching `*`. We shouldn't bother trying to guess what GHC thinks the current system is called.
