From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Thu, 23 Apr 2020 14:52:34 +0000
Message-ID: <82753.rc413865509@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406789937@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406789937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r413865509
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,159 @@
> [...]
> +      type = types.attrs;
> +      default = {
> +        database = {
> +          unix_socket = "/var/run/mysqld/mysqld.sock";
> +          host = "localhost";
> +          database = "engelsystem";
> +          username = "engelsystem";
> +          password = "";

On `NixOS/nixpkgs`'s `master`-branch. If you don't have the `NixOS/nixpkgs` repo added as a remote, you can add it and rebase on `master` like this:
```sh
git remote add nixpkgs https://github.com/NixOS/nixpkgs.git
git pull --rebase nixpkgs master
```
