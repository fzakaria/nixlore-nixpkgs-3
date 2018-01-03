From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lzma: loosen version bounds for test dependencies
Date: Wed, 03 Jan 2018 18:20:21 +0000
Message-ID: <33360.rc159492552@nixpkgs.nixlore.dev>
In-Reply-To: <33360.rc159395980@nixpkgs.nixlore.dev>
References: <33360@nixpkgs.nixlore.dev> <33360.rc159395980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33360#discussion_r159492552
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -566,6 +566,9 @@ self: super: {
>    # https://github.com/alphaHeavy/lzma-enumerator/issues/3
>    lzma-enumerator = dontCheck super.lzma-enumerator;
>  
> +  # Unpin some versions
> +  lzma = appendPatch super.lzma ./patches/lzma-tests.patch;

Please add that URL into the source code; it should replace the "Unpin some versions" comment.
