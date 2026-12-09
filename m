From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yanone-kaffeesatz: build from source, use installFonts
Date: Wed, 09 Dec 2026 00:17:38 +0000
Message-ID: <531833.rc4849747352@nixpkgs.nixlore.dev>
In-Reply-To: <531833.patch.219feb1cd37b@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.patch.219feb1cd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4849747352
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209001738.gQgn4Lk6uZdmiO_AeOHHlKatYulLU54w9bZXyGIk7Xw@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +    installFonts
> +    python3Packages.fontmake
> +    python3Packages.fontbakery
> +    python3Packages.gftools
> +  ];
>  
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;

```suggestion
  nativeBuildInputs = [
    installFonts
    python3Packages.gftools
  ];
```
