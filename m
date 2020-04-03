From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-full: init SQL and CSV support
Date: Fri, 03 Apr 2020 07:49:40 +0000
Message-ID: <77619.rc402797336@nixpkgs.nixlore.dev>
In-Reply-To: <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
References: <77619@nixpkgs.nixlore.dev> <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77619#discussion_r402797336
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5730,6 +5730,10 @@ in
>  
>    parallel = callPackage ../tools/misc/parallel { };
>  
> +  parallel-full = callPackage ../tools/misc/parallel/wrapper.nix {
> +    extraPerlPackages = with perlPackages; [ DBI DBDPg DBDSQLite DBDCSV TextCSV ];

All-packages.nix is quite hard to navigate. A user looking at the package will likely look at wrapper.nix first. Therefore I would move the default perlPackages to `wrapper.nix`.
