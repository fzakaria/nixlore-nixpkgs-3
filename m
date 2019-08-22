From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Thu, 22 Aug 2019 17:00:33 +0000
Message-ID: <66645.rc316786825@nixpkgs.nixlore.dev>
In-Reply-To: <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r316786825
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1608,6 +1608,11 @@ in {
>  
>    dugong = callPackage ../development/python-modules/dugong {};
>  
> +  easysnmp = callPackage ../development/python-modules/easysnmp {
> +    openssl = pkgs.openssl;

This shouldn't be necessary, pythonPackages will fill missing stuff in from pkgs.
