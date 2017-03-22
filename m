From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Wed, 22 Mar 2017 17:41:47 +0000
Message-ID: <24146.rc107483089@nixpkgs.nixlore.dev>
In-Reply-To: <24146.rc107480256@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev> <24146.rc107480256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#discussion_r107483089
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/wordpress.nix b/nixos/modules/services/web-servers/apache-httpd/wordpress.nix
> @@ -137,9 +137,33 @@ in
> [...]
> +        recommended to use the $dbPasswordFile option since that gives you control over
> +        the security of the password. $dbPasswordFile also takes precedence over $dbPassword.
> +      '';
>        example = "wordpress";
>      };
> +    dbPasswordFile = mkOption {
> +      type = types.str;
> +      default = toString (pkgs.writeTextFile {

Correct, otherwise the manual is rebuilt when `dbPassword` changes in your config.
