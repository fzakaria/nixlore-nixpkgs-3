From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: specify option types, add tests
Date: Fri, 15 Mar 2019 15:37:54 +0000
Message-ID: <57550.rc266035867@nixpkgs.nixlore.dev>
In-Reply-To: <57550.rc265993220@nixpkgs.nixlore.dev>
References: <57550@nixpkgs.nixlore.dev> <57550.rc265993220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57550#discussion_r266035867
X-GitHub-Login: florianjacob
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

Tiny little missing " I failed to see. *squints at manual*

Good catch! Also fixed the wrong indentation of the ensureUsers top-level literal example.
