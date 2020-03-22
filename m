From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 18:19:14 +0000
Message-ID: <82711.rc396124711@nixpkgs.nixlore.dev>
In-Reply-To: <82711.rc396093115@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.rc396093115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396124711
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -22,6 +22,15 @@ let
>        '';
>      };
>  
> +    jemalloc-mariadb = {

Rechecked.
There was a conflict with this parameter.
```
  systemd.services.mysql = with pkgs; {
    environment = {
      LD_PRELOAD = "${pkgs.jemalloc450}/lib/libjemalloc.so";
    };
```
Removed.
Now with this parameter:
```
  environment.memoryAllocator.provider = "graphene-hardened";
```
MySQL service crashed.
With "jemalloc" and "scudo" correct work.
