From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Sat, 09 May 2020 10:31:49 +0000
Message-ID: <82753.rc422480618@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406789937@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406789937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r422480618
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

It's detailed in #84993, but essentially the `unix_socket` option is an argument to the `pdo_mysql` extension which should now default to the correct path, since it's specified when building the extension.
