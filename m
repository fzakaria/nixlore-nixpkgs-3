From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Mon, 11 Mar 2019 22:24:27 +0000
Message-ID: <56839.rc264455529@nixpkgs.nixlore.dev>
In-Reply-To: <56839.rc264202763@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev> <56839.rc264202763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#discussion_r264455529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1311,7 +1311,7 @@ in {
>  
>    canmatrix = callPackage ../development/python-modules/canmatrix {};
>  
> -  cairocffi = callPackage ../development/python-modules/cairocffi {};
> +  inherit (callPackage ../development/python-modules/cairocffi {}) cairocffi cairocffi_0_9;

You're right! That made the fix for `thumbor` far easier. I also exposed `cairocffi_1_0` and `cairocffi_0_9` for now as it seems to be a common pattern to add all versioned attributes to the package set and alias one of those to the default package name.
