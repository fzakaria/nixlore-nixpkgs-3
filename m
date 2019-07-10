From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Wed, 10 Jul 2019 06:55:09 +0000
Message-ID: <64445.rc301909954@nixpkgs.nixlore.dev>
In-Reply-To: <64445.patch.b6162804e5f6@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev> <64445.patch.b6162804e5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#discussion_r301909954
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5293,6 +5293,8 @@ in {
>  
>    pluggy = callPackage ../development/python-modules/pluggy {};
>  
> +  pluggy_0_8 = callPackage ../development/python-modules/pluggy/0_8.nix {};

This one will have to always be used with Python 2. Note though, if we notice breakage due to this change, then that means we won't be able to support pytest 3 anymore.
