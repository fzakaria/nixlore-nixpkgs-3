From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kestra: 1.3.0 -> 2.0.0
Date: Mon, 28 Dec 2026 00:13:34 +0000
Message-ID: <569724.rc5069234303@nixpkgs.nixlore.dev>
In-Reply-To: <569724.rc4174950230@nixpkgs.nixlore.dev>
References: <569724@nixpkgs.nixlore.dev> <569724.rc4174950230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569724#discussion_r5069234303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -22,25 +29,35 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    hash = "sha256-oAGFD3yKpym+qTehKDlXZAniCoxwIjPvl4QJby7vA6w=";
>    };
>  
> -  postPatch = ''
> +  patches = [
> +    # Fix a double Py_DECREF in ionc_write_annotations when annotations aren't a list/tuple,
> +    # which corrupts the heap (crashes the test suite on darwin with Python 3.14)
> +    ./fix-annotations-double-decref.patch

Handled in #608273.
