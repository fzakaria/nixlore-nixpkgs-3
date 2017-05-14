From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mypy: 0.501 -> 0.511
Date: Sun, 14 May 2017 11:33:44 +0000
Message-ID: <25715.rc116378582@nixpkgs.nixlore.dev>
In-Reply-To: <25715.rc116155379@nixpkgs.nixlore.dev>
References: <25715@nixpkgs.nixlore.dev> <25715.rc116155379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25715#discussion_r116378582
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7144,7 +7144,7 @@ with pkgs;
>  
>    grabserial = callPackage ../development/tools/grabserial { };
>  
> -  mypy = callPackage ../development/tools/mypy { };
> +  mypy = python3Packages.callPackage ../development/tools/mypy { };

I can change it if you want, but I personally prefer not to rely on the structure of attributes in a package definition.
