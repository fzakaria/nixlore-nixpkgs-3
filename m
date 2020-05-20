From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex2jar: init at 2.0
Date: Wed, 20 May 2020 13:20:15 +0000
Message-ID: <88425.rc428003600@nixpkgs.nixlore.dev>
In-Reply-To: <88425.patch.e682df2ef038@nixpkgs.nixlore.dev>
References: <88425@nixpkgs.nixlore.dev> <88425.patch.e682df2ef038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88425#discussion_r428003600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/dex2jar/default.nix b/pkgs/development/tools/java/dex2jar/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    # fixup path to java
> +    sed -i 's#^java#${jre}/bin/java#' d2j_invoke.sh
> +
> +    mv * $f
> +    for i in $f/*.sh; do
> +      n=$(basename ''${i%.sh})
> +      makeWrapper $i $bin/$n

```suggestion
      ln -s $i $bin/$n
```
