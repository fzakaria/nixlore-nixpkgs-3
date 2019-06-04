From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Tue, 04 Jun 2019 15:55:25 +0000
Message-ID: <44343.rc290371697@nixpkgs.nixlore.dev>
In-Reply-To: <44343.rc290364035@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.rc290364035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r290371697
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14358,7 +14358,7 @@ in
>  
>    mariadb = callPackage ../servers/sql/mariadb {
>      asio = asio_1_10;
> -    jemalloc = jemalloc.override ({ disableInitExecTls = true; });
> +    jemalloc = jemalloc450.override ({ disableInitExecTls = true; });

Sounds good, let's explain it in the code with a comment like

```
# As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
```

so that when `jemalloc450` disappears some time in the future, the person who does it knows what's going on.
