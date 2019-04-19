From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyramid_chameleon: fix build by patching tests
Date: Fri, 19 Apr 2019 02:27:04 +0000
Message-ID: <59860.rc276887621@nixpkgs.nixlore.dev>
In-Reply-To: <59860.patch.504e1284de72@nixpkgs.nixlore.dev>
References: <59860@nixpkgs.nixlore.dev> <59860.patch.504e1284de72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59860#discussion_r276887621
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyramid_chameleon/default.nix b/pkgs/development/python-modules/pyramid_chameleon/default.nix
> @@ -16,6 +16,10 @@ buildPythonPackage rec {
>      sha256 = "d176792a50eb015d7865b44bd9b24a7bd0489fa9a5cebbd17b9e05048cef9017";
>    };
>  
> +  patches = [
> +    ./test-renderers-pyramid-import.patch

```suggestion
    # https://github.com/Pylons/pyramid_chameleon/pull/25
    ./test-renderers-pyramid-import.patch
```
