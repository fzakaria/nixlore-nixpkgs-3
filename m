From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Fri, 10 Apr 2020 15:06:48 +0000
Message-ID: <82753.rc406799290@nixpkgs.nixlore.dev>
In-Reply-To: <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r406799290
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,159 @@
> [...]
> +    };
> +    services.engelsystem.config.database = {
> +      unix_socket = "/var/run/mysqld/mysqld.sock";
> +      host = "localhost";
> +      database = "engelsystem";
> +      username = "engelsystem";
> +      password = "";
> +    };

This is not necessary, since you're already setting all of this in the `default` section of `services.engelsystem.config`, and would cause conflicts if with the user's configuration if they changed any of these parameters.
