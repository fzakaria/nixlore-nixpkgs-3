From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: run ExecStartPost as root (again) to preserve compatibility with secured installs
Date: Mon, 01 Jul 2019 01:14:01 +0000
Message-ID: <63862.rc298859018@nixpkgs.nixlore.dev>
In-Reply-To: <63862.rc298836732@nixpkgs.nixlore.dev>
References: <63862@nixpkgs.nixlore.dev> <63862.rc298836732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63862#discussion_r298859018
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
> @@ -28,6 +28,12 @@ import ./make-test.nix ({ pkgs, ...} : {
>        {
>          users.users.testuser = { };
>          services.mysql.enable = true;
> +        services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''

@flokli well this is merely a test to ensure someone doesn't make this mistake again. I also would like our `mysql` module to either have a secure option of just come secure by default, but that is for another PR.
