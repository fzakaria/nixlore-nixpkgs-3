From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 12:22:09 +0000
Message-ID: <83769.rc410186030@nixpkgs.nixlore.dev>
In-Reply-To: <83769.patch.2d86cca35edb@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev> <83769.patch.2d86cca35edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410186030
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -266,7 +373,13 @@ in
>        "d ${cfg.stateDir}/meta 0750 ${user} ${group} - -"
>        "d ${cfg.stateDir}/pages 0750 ${user} ${group} - -"
>        "d ${cfg.stateDir}/tmp 0750 ${user} ${group} - -"
> -    ];
> +      "C ${cfg.usersFile} 0640 ${user} ${group} - ${pkg hostName cfg}/share/dokuwiki/conf/users.auth.php.dist"
> +    ] ++ lib.optional (cfg.acl == null) "C ${cfg.aclFile} 0640 ${user} ${group} - ${pkg hostName cfg}/share/dokuwiki/conf/acl.auth.php"

```suggestion
    ] ++ lib.optional (cfg.acl == null) "C ${cfg.aclFile} 0640 ${user} ${group} - ${pkg hostName cfg}/share/dokuwiki/conf/acl.auth.php.dist"
```
