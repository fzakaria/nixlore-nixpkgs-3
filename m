From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 17:35:25 +0000
Message-ID: <82711.rc396120213@nixpkgs.nixlore.dev>
In-Reply-To: <82711.rc396102392@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.rc396102392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396120213
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12220,8 +12220,7 @@ in
>    jbigkit = callPackage ../development/libraries/jbigkit { };
>  
>    jemalloc = callPackage ../development/libraries/jemalloc { };
> -
> -  jemalloc450 = callPackage ../development/libraries/jemalloc/jemalloc450.nix { };
> +  jemalloc-mariadb = callPackage ../development/libraries/jemalloc/jemalloc450.nix { disableInitExecTls = true; };

such an variant was...
https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396067671
