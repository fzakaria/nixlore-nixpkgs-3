From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Sun, 13 Sep 2026 19:36:37 +0000
Message-ID: <562609.rc4000648232@nixpkgs.nixlore.dev>
In-Reply-To: <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev> <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#discussion_r4000648232
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260913193637.0I6HrcS_jEVsRppYEe05Hen9WDPvXe4GadbpFdGKVcg@z>

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
> @@ -101,117 +102,202 @@ let
> [...]
> -  postUnpack = ''
> -    export sourceRoot=$PWD/$sourceRoot
> -    (
> -      cd $sourceRoot
> -      tar -xf Sources/cnrdrvcups-lb-${version}-1.${suffix2}.tar.xz
> -    )
> -  '';
> +let

The extra let is unnecessary (let ... in let ... in)
