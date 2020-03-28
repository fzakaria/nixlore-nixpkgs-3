From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sat, 28 Mar 2020 17:05:13 +0000
Message-ID: <82711.rc399685178@nixpkgs.nixlore.dev>
In-Reply-To: <82711.rc399683902@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.rc399683902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r399685178
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15875,7 +15875,7 @@ in
>    mariadb = callPackage ../servers/sql/mariadb {
>      # As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
>      # https://jira.mariadb.org/browse/MDEV-15034
> -    jemalloc = jemalloc450.override ({ disableInitExecTls = true; });
> +    jemalloc = jemalloc450;

jemmalloc450 is not used anywhere.
Use this variant?
```
  mariadb = callPackage ../servers/sql/mariadb {
    # As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
    # https://jira.mariadb.org/browse/MDEV-15034
    jemalloc = jemalloc450-mariadb;

...
    jemalloc450 = callPackage ../development/libraries/jemalloc/jemalloc450.nix { };
    jemalloc450-mariadb = callPackage ../development/libraries/jemalloc/jemalloc450.nix { disableInitExecTls = true; };
```
