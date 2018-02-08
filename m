From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Thu, 08 Feb 2018 17:50:58 +0000
Message-ID: <34296.rc167015717@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc165808502@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc165808502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r167015717
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5667,6 +5686,24 @@ in {
>      };
>    };
>  
> +  # needed for isso 0.10.6
> +  misaka_1 = buildPythonPackage rec {

so something like
```nix
let misaka_1 = buildPythonPackage {...}; in
buildPythonPackage {name="isso-..."; propagatedBuildInputs = [misaka_1 ... ] ;...}
```
right?
