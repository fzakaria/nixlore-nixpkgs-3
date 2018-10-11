From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 12:45:20 +0000
Message-ID: <48189.rc224432652@nixpkgs.nixlore.dev>
In-Reply-To: <48189.rc224423429@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev> <48189.rc224423429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#discussion_r224432652
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
> @@ -0,0 +1,40 @@
> [...]
> +          ensurePermissions = { "redmine.*" = "ALL PRIVILEGES"; };
> +        }
> +      ];
> +
> +      services.redmine.enable = true;
> +      services.redmine.database.socket = "/run/mysqld/mysqld.sock";
> +      services.redmine.plugins = {
> +        redmine_env_auth = builtins.fetchurl {

The builtin version works during evaluation time, the package version works as one of the build steps.
