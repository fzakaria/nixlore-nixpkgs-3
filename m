From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mat2: fix broken build
Date: Sat, 19 Dec 2026 19:53:00 +0000
Message-ID: <603855.rc4989660433@nixpkgs.nixlore.dev>
In-Reply-To: <603855.patch.dadc8afbb276@nixpkgs.nixlore.dev>
References: <603855@nixpkgs.nixlore.dev> <603855.patch.dadc8afbb276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603855#discussion_r4989660433
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219195300.phg4908VCoplXTvyemR9UQrLsxo4AZsD-9VsDM8nBoY@z>

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -48,6 +49,11 @@ buildPythonPackage (finalAttrs: {
>      ./executable-name.patch
>      # hardcode path to mat2 executable
>      ./tests.patch
> +    # https://github.com/jvoisin/mat2/commit/4d2ec1523b058629a2b95fac9468d1218d7f7799
> +    (fetchpatch {
> +      url = "https://github.com/jvoisin/mat2/commit/4d2ec1523b058629a2b95fac9468d1218d7f7799.patch";
> +      hash = "sha256-0TBhEOcE/BCtr457dKCNOTGK1kNlRSKlST4qWL+ZB3M=";

```suggestion
      hash = "sha256-+YXmPvQIazuHIiDIQYYEZTURBJSM6e7zVElFUZT9WOs=";
```
