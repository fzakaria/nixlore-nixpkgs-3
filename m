From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sat, 28 Mar 2020 17:53:52 +0000
Message-ID: <82711.rc399690322@nixpkgs.nixlore.dev>
In-Reply-To: <82711.rc399683902@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.rc399683902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r399690322
X-GitHub-Login: flokli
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

Still, I don't see how your PR changes anything. You just move the override from one process to another - the same derivation is passed as `jemalloc` to the `mysql` derivation.
