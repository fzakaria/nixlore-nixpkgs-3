From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: run ExecStartPost as root (again) to preserve compatibility with secured installs
Date: Sun, 30 Jun 2019 14:24:11 +0000
Message-ID: <63862.rc298836732@nixpkgs.nixlore.dev>
In-Reply-To: <63862.patch.d9193f9edab2@nixpkgs.nixlore.dev>
References: <63862@nixpkgs.nixlore.dev> <63862.patch.d9193f9edab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63862#discussion_r298836732
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
> @@ -28,6 +28,12 @@ import ./make-test.nix ({ pkgs, ...} : {
>        {
>          users.users.testuser = { };
>          services.mysql.enable = true;
> +        services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''

I think we should add support for secured installations as an option instead of doing it here, if the current state is terribly insecure. It shouldn't be too complicated, and in general will make these setups more predictable.
