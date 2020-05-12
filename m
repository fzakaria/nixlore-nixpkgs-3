From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yq: 2.8.1 -> 2.9.2
Date: Tue, 12 May 2020 19:39:41 +0000
Message-ID: <73424.rc423986959@nixpkgs.nixlore.dev>
In-Reply-To: <73424.patch.5825ee14b968@nixpkgs.nixlore.dev>
References: <73424@nixpkgs.nixlore.dev> <73424.patch.5825ee14b968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73424#discussion_r423986959
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11071,7 +11071,9 @@ in
>    yodl = callPackage ../development/tools/misc/yodl { };
>  
>    yq = callPackage ../development/tools/yq {
> -    inherit (python3Packages) buildPythonApplication fetchPypi pyyaml xmltodict;
> +    inherit (python3Packages)
> +    buildPythonApplication fetchPypi pyyaml xmltodict argcomplete pytest
> +    coverage flake8 toml;

```suggestion
    buildPythonApplication fetchPypi argcomplete pyyaml xmltodict pytest coverage flake8 toml;
```
