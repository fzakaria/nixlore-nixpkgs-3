From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Support configuring the log level
Date: Fri, 07 Dec 2018 00:04:09 +0000
Message-ID: <51624.rc239659139@nixpkgs.nixlore.dev>
In-Reply-To: <51624.patch.3c54d6b2f8e7@nixpkgs.nixlore.dev>
References: <51624@nixpkgs.nixlore.dev> <51624.patch.3c54d6b2f8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51624#discussion_r239659139
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -54,6 +54,12 @@ in
>          description = "The database directory.";
>        };
>  
> +      logLevel = mkOption {
> +        type = types.int;

Can you make this `types.string`, and add a link to https://www.openldap.org/doc/admin24/slapdconfig.html#loglevel%20%3Clevel%3E in the description?

Being able to set `logLevel = "acl trace";` seems a bit more clear than `129`.
