From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:57:20 +0000
Message-ID: <61253.rc401313085@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.91f21c608b95@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.91f21c608b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401313085
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      sha256 = "068sl5x9z05j1wagfjwz3yrxnk1r8ikb8wrx931ckrsnbv7kz0ax";
> +    };
> +  };
> +in
> +  stdenvNoCC.mkDerivation rec {
> +    pname = "resnet";
> +    version = "2016-08-28";
> +    installPhase = ''

```suggestion
    buildCommand = ''
```
and can get rid of `phases`
