From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Sat, 09 Nov 2019 10:35:56 +0000
Message-ID: <72956.rc344438538@nixpkgs.nixlore.dev>
In-Reply-To: <72956.rc344378833@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev> <72956.rc344378833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#discussion_r344438538
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4929,7 +4929,7 @@ in {
>  
>    rply = callPackage ../development/python-modules/rply {};
>  
> -  rpm = toPythonModule (pkgs.rpm.override{inherit python;});
> +  rpm = disabledIf (!isPy3k) (toPythonModule (pkgs.rpm.override{ inherit python; }));

If the override is removed, it always build with the default python3 version in nixpkgs. I.e. `nix-build -A python36Packages.rpm` and `nix-build -A python37Packages.rpm` would be the same derivation, when they shouldn't be.
