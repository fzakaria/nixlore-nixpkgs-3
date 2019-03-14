From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nsis: init at 3.04
Date: Thu, 14 Mar 2019 19:15:08 +0000
Message-ID: <56990.rc265727517@nixpkgs.nixlore.dev>
In-Reply-To: <56990.patch.ab9f31114b3c@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev> <56990.patch.ab9f31114b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990#discussion_r265727517
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src =
> +    fetchurl {
> +      url = "https://vorboss.dl.sourceforge.net/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
> +      sha256 = "1xgllk2mk36ll2509hd31mfq6blgncmdzmwxj3ymrwshdh23d5b0";
> +    };
> +  srcWinDistributable =
> +    fetchzip {
> +      url = "https://vorboss.dl.sourceforge.net/project/nsis/NSIS%203/${version}/nsis-${version}.zip";

```suggestion
      url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
```
