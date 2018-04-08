From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 08 Apr 2018 20:54:18 +0000
Message-ID: <38147.rc179961029@nixpkgs.nixlore.dev>
In-Reply-To: <38147.rc179938276@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev> <38147.rc179938276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#discussion_r179961029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11918,7 +11918,10 @@ in {
>    pika-pool = callPackage ../development/python-modules/pika-pool { };
>    platformio = callPackage ../development/python-modules/platformio { };
>  
> -  kmsxx = callPackage ../development/libraries/kmsxx { };
> +  kmsxx = callPackage ../development/libraries/kmsxx {
> +    # overrideCC isn't defined here, let's do without it
> +    stdenv = stdenv.override { allowedRequisites = null; cc = pkgs.gcc6; };

I came up with an even better solution: `inherit (pkgs.kmsxx) stdenv;`.
And you should maybe add `name = "${python.executable}-${pkgs.kmsxx.name}"`.
So we have
```
kmsxx = (callPackage ../development/libraries/kmsxx {
  inherit (pkgs.kmsxx) stdenv;
}).overrideAttrs (oldAttrs: {
  name = "${python.executable}-${pkgs.kmsxx.name}";
});
```
