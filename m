From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Fri, 23 Aug 2019 17:15:57 +0000
Message-ID: <66645.rc317226041@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc316786825@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc316786825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r317226041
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

Still :-1: on this. I'd be against adding something called `openssl` or `net_snmp` to python-packages anyway, and there are plenty of other packages using non-python deps without them being threaded through specifically. (also, if you really want to, you can rephrase this as `inherit (pkgs) openssl net_snmp`).
