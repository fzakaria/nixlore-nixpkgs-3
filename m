From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Wed, 10 Jul 2019 10:05:37 +0000
Message-ID: <64445.rc301985476@nixpkgs.nixlore.dev>
In-Reply-To: <64445.rc301909954@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev> <64445.rc301909954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#discussion_r301985476
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5293,6 +5293,8 @@ in {
>  
>    pluggy = callPackage ../development/python-modules/pluggy {};
>  
> +  pluggy_0_8 = callPackage ../development/python-modules/pluggy/0_8.nix {};

I tried, but it breaks 
+ `python3Packages.pytest_3` it would use pluggy=0.12.0, which was the original bug report
+ `python{2,3}Packages.pytest` because it requires [`pluggy>=0.12`](https://github.com/pytest-dev/pytest/blob/4.6.3/setup.py#L17)
>  then that means we won't be able to support pytest 3 anymore.

I'm inclined to drop pytest_3, only 9 packages depend on it
