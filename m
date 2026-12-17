From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkMautrixBridge: init
Date: Thu, 17 Dec 2026 21:40:52 +0000
Message-ID: <600133.rc4969590119@nixpkgs.nixlore.dev>
In-Reply-To: <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev> <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133#discussion_r4969590119
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217214052.lsA0NCyol8cihgrd8kDFQJaGVpPByODHn4Qt-AyM7FE@z>

> diff --git a/doc/build-helpers/special/mkmautrixbridge.section.md b/doc/build-helpers/special/mkmautrixbridge.section.md
> @@ -0,0 +1,88 @@
> [...]
> +# Using goolm instead of libolm
> +
> +```nix
> +{ pkgs, ... }:
> +{
> +  services.mautrix-whatsapp.package = pkgs.mautrix-whatsapp.override { withGoolm = true; };
> +}
> +```

goolm is now the default, see for example https://github.com/NixOS/nixpkgs/pull/603306


````suggestion
:::{.example #ex-pkgs-mkMautrixBridge-libolm}

# Using libolm instead of goolm

```nix
{ pkgs, ... }:
{
  services.mautrix-whatsapp.package = pkgs.mautrix-whatsapp.override { withGoolm = false; };
}
```
````
