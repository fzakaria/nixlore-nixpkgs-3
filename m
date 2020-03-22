From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 14:52:50 +0000
Message-ID: <82711.rc396102392@nixpkgs.nixlore.dev>
In-Reply-To: <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396102392
X-GitHub-Login: flokli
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

```suggestion
  jemalloc450-mariadb = callPackage ../development/libraries/jemalloc/jemalloc450.nix { disableInitExecTls = true; };
```
