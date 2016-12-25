From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python sphinxcontrib-newsfeed-0.1.4
Date: Sun, 25 Dec 2016 09:26:47 +0000
Message-ID: <21346.rc93826324@nixpkgs.nixlore.dev>
In-Reply-To: <21346.patch.02a839bffc25@nixpkgs.nixlore.dev>
References: <21346@nixpkgs.nixlore.dev> <21346.patch.02a839bffc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21346#discussion_r93826324
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -24571,6 +24571,22 @@ in {
>      };
>    });
>  
> +  sphinxcontrib_newsfeed = buildPythonPackage (rec {
> +    name = "sphinxcontrib-newsfeed-${version}";
> +    version = "0.1.4";
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/2b/5e/8bc839b5c4ef030bf26eede24208a49f25d00033cbd4969b3895264f14db/${name}.tar.gz";

You could prefer

```
url = "mirror://pypi/s/sphinxcontrib-newsfeed/${name}.tar.gz";
```

With this form, future updates are simpler (`version` and `sha256` have to be updated, not the `url`).
