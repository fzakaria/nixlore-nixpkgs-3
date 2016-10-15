From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamllint: init 0.5.2
Date: Sat, 15 Oct 2016 21:47:05 +0000
Message-ID: <19583.rc83540871@nixpkgs.nixlore.dev>
In-Reply-To: <19583.patch.bd8308fe24da@nixpkgs.nixlore.dev>
References: <19583@nixpkgs.nixlore.dev> <19583.patch.bd8308fe24da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19583#discussion_r83540871
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30691,4 +30691,25 @@ in modules // {
> [...]
>      };
>    };
> +
> +  yamllint = buildPythonPackage rec {
> +    name = "${pname}-${version}";
> +    pname = "yamllint";
> +    version = "0.5.1";
> +    disabled = ! isPy27;

This looks erroneously tied to 2.7?

> Written in Python (compatible with Python 2 & 3).
