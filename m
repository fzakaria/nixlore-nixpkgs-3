From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sat, 28 Mar 2020 16:52:55 +0000
Message-ID: <82711.rc399683850@nixpkgs.nixlore.dev>
In-Reply-To: <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r399683850
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12353,7 +12353,7 @@ in
>  
>    jemalloc = callPackage ../development/libraries/jemalloc { };
>  
> -  jemalloc450 = callPackage ../development/libraries/jemalloc/jemalloc450.nix { };
> +  jemalloc450 = callPackage ../development/libraries/jemalloc/jemalloc450.nix { disableInitExecTls = true; };

This still changes `pkgs.jemalloc450` for all packages referring it?
