From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Brother MFC6490CW driver
Date: Fri, 10 Apr 2020 15:09:25 +0000
Message-ID: <84798.rc406800440@nixpkgs.nixlore.dev>
In-Reply-To: <84798.patch.dceb5bf7104f@nixpkgs.nixlore.dev>
References: <84798@nixpkgs.nixlore.dev> <84798.patch.dceb5bf7104f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84798#discussion_r406800440
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix b/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +in rec {
> +  driver = pkgsi686Linux.stdenv.mkDerivation rec {
> +    inherit version;
> +    src = fetchurl {
> +      url = "https://download.brother.com/welcome/dlf006180/${model}lpr-${version}.i386.deb";
> +      sha256 = "1p33aal3dv3r03v9nbafrzx2bhij34hrsg2d71kwm738a8n18vnj";
> +    };
> +    name = "${model}drv-${version}";

```
name = "${model}lpr-${version}"
```

To reflect upstream package name and the name exposed in the all-packages.nix module.
