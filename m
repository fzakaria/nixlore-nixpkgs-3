From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 12:34:02 +0000
Message-ID: <48189.rc224429209@nixpkgs.nixlore.dev>
In-Reply-To: <48189.rc224423429@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev> <48189.rc224423429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#discussion_r224429209
X-GitHub-Login: aanderse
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

Out of curiosity... any reason why that is? I haven't found a great source of documentation for the Nix standard library with explanations on when I should use function A vs function B (I've noticed several functions in the builtin namespace have other versions...).

I've made the changes so hopefully ofborg will build now.
