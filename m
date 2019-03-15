From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: specify option types, add tests
Date: Fri, 15 Mar 2019 14:02:33 +0000
Message-ID: <57550.rc265993220@nixpkgs.nixlore.dev>
In-Reply-To: <57550.patch.5bec5e8cb159@nixpkgs.nixlore.dev>
References: <57550@nixpkgs.nixlore.dev> <57550.patch.5bec5e8cb159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57550#discussion_r265993220
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -134,6 +154,36 @@ in
> [...]
> +
> +                For more information on how to specify the target
> +                and on which privileges exist, see the
> +                <link xlink:href="https://mariadb.com/kb/en/library/grant/">GRANT syntax</link>.
> +                The attributes are used as `GRANT ''${attrName} ON ''${attrValue}`.
> +              '';
> +              example = {
> +                "database.*" = "ALL PRIVILEGES";

This needs `example = literalExample ''...` to show up correcly formatted in the docs
