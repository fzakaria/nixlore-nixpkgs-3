From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:29:58 +0000
Message-ID: <64952.rc304187697@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.1659822cd415@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.1659822cd415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304187697
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-annotate/default.nix b/pkgs/development/python-modules/pytest-annotate/default.nix
> @@ -14,9 +14,17 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ pyannotate pytest ];
> +  propagatedBuildInputs = [
> +    pyannotate
> +    pytest
> +  ];
>  
> -  # not testing for a testing module...
> +  postConfigure = ''

```suggestion
  postPatch = ''
```
