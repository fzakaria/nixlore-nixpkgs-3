From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Wed, 06 May 2020 12:23:38 +0000
Message-ID: <84136.rc420747942@nixpkgs.nixlore.dev>
In-Reply-To: <84136.patch.585bbc598c17@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev> <84136.patch.585bbc598c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r420747942
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -101,6 +101,15 @@ common = rec { # attributes common to both builds
>  
>    passthru.mysqlVersion = "5.7";
>  
> +  passthru.tests = {
> +    mariadb-galera-mariabackup = nixosTests.mariadb-galera-mariabackup;

You also need to add `nixosTests` as an argument at the top of this file.
