From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Tue, 04 Jun 2019 15:39:49 +0000
Message-ID: <44343.rc290364035@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r290364035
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

There is probably a reason for this change, it would be good to add a comment that states this reason.
