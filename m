From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python33Packages.mezzanine Fix
Date: Wed, 02 Nov 2016 12:44:38 +0000
Message-ID: <20019.rc86132294@nixpkgs.nixlore.dev>
In-Reply-To: <20019.patch.8617a068b8ed@nixpkgs.nixlore.dev>
References: <20019@nixpkgs.nixlore.dev> <20019.patch.8617a068b8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20019#discussion_r86132294
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9719,6 +9719,9 @@ in {
>      name = "Django-${version}";
>      version = "1.6.11";
>  
> +    # Support to python-3.4 and higher was introduced in django_1_7
> +    disabled = !(isPy26 || isPy27 || isPy33);
> +

`disabled = pythonOlder "3.4"`
