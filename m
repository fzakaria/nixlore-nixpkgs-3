From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 14:54:38 +0000
Message-ID: <82711.rc396102558@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396102558
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -22,6 +22,15 @@ let
> [...]
>      };
>  
> +    jemalloc-mariadb = {
> +      libPath = "${pkgs.jemalloc-mariadb}/lib/libjemalloc.so";
> +      description = ''
> +        A general purpose allocator that emphasizes fragmentation avoidance
> +        and scalable concurrency support. This version of jemalloc is
> +        compatible with mariadb.

```suggestion
        A general purpose allocator that emphasizes fragmentation avoidance
        and scalable concurrency support.
        MariaDB versions before 10.5.1 need a special version of jemalloc, otherwise they'll crash on start.
```
