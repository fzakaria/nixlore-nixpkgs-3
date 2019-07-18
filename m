From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Thu, 18 Jul 2019 19:36:51 +0000
Message-ID: <64993.rc305082649@nixpkgs.nixlore.dev>
In-Reply-To: <64993@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#discussion_r305082649
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/video2midi/default.nix b/pkgs/development/python-modules/video2midi/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -    pythonPackages = python2Packages;
> +    pythonPackages = pythonPackages;
>      enableFfmpeg = true;
>    });
>  in stdenv.mkDerivation rec {
>    pname = "video2midi";
> -  version = "0.3.7";
> +  version = "0.3.9.1";

```suggestion

  format = "other";
```

Will be needed when you switch to `buildPythonApplication` since it doesn't use `setuptools` but a custom `installPhase`.
