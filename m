From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Support configuring the log level
Date: Sun, 09 Dec 2018 21:17:42 +0000
Message-ID: <51624.rc240053651@nixpkgs.nixlore.dev>
In-Reply-To: <51624.patch.3c54d6b2f8e7@nixpkgs.nixlore.dev>
References: <51624@nixpkgs.nixlore.dev> <51624.patch.3c54d6b2f8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51624#discussion_r240053651
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -139,7 +146,7 @@ in
>          chown -R "${cfg.user}:${cfg.group}" "${cfg.dataDir}"
>        '';
>        serviceConfig.ExecStart =
> -        "${openldap.out}/libexec/slapd -d 0 " +
> +        "${openldap.out}/libexec/slapd -d ${toString cfg.logLevel} " +

We don't need `toString` here anymore, as it already is a string now.
