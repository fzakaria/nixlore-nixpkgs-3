From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 08 Apr 2018 07:33:34 +0000
Message-ID: <38147.rc179938376@nixpkgs.nixlore.dev>
In-Reply-To: <38147.rc179938276@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev> <38147.rc179938276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#discussion_r179938376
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

However, I think doing it similar to dlib expression would be a better approach:
```
  dlib = buildPythonPackage rec {
    inherit (pkgs.dlib) name src nativeBuildInputs meta;

    buildInputs = pkgs.dlib.buildInputs ++ [ self.boost ];

    checkInputs = with self; [ pytest ];
  };
```
