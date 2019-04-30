From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 30 Apr 2019 17:17:52 +0000
Message-ID: <58834.rc279852610@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r279852610
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12621,7 +12621,7 @@ in
>  
>    rlog = callPackage ../development/libraries/rlog { };
>  
> -  rocksdb = callPackage ../development/libraries/rocksdb { jemalloc = jemalloc450; };
> +  rocksdb = callPackage ../development/libraries/rocksdb { };
>  
>    rocksdb_lite = rocksdb.override { enableLite = true; };

I guess you can remove this also, since this isn't supported anymore
