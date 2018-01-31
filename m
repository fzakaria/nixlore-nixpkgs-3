From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Wed, 31 Jan 2018 23:15:07 +0000
Message-ID: <34473.rc165217648@nixpkgs.nixlore.dev>
In-Reply-To: <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev> <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#discussion_r165217648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2012,6 +2012,83 @@ in {
>      doCheck = false;
>    });
>  
> +  can = buildPythonPackage rec {
> +    rev = "2.0.0";
> +    name = "can-${rev}";
> +
> +    src = pkgs.fetchFromGitHub {

Please use `fetchPypi` if possible. This makes it easier to override the `src`.
