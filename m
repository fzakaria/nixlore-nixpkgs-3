From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 14:01:41 +0000
Message-ID: <60423.rc284270930@nixpkgs.nixlore.dev>
In-Reply-To: <60423.rc284266719@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.rc284266719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284270930
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -0,0 +1,59 @@
> [...]
> +  sha256 = {
> +    "i686-linux" = "c45be9ff32a5acef91befc85d545402daac5cef627fe8f17fea40ae387b35b22";
> +    "x86_64-linux" = "7a87f19bc48cbe017321c72da244d879a7da364b92b3a89b742d437ffcd585d3";
> +    "x86_64-darwin" = "e393be5dd82ea1900e3a0597b6cb2e4c924b6acda4297d9d3eff5abcc857f32c";
> +  }.${system};
> +
> +  src = fetchurl {
> +    name = "VSCodium_${version}_${plat}.${archive_fmt}";

Not for darwin, hence:

```nix
archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
```
