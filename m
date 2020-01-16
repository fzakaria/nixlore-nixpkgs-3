From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 21:58:01 +0000
Message-ID: <77830.rc367671681@nixpkgs.nixlore.dev>
In-Reply-To: <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367671681
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +        DOKUWIKI_ACL_AUTH_CONFIG = if (cfg.acl != null) then "${dokuwikiAclAuthConfig}" else "${cfg.aclFile}";
> +        DOKUWIKI_LOCAL_CONFIG = "${dokuwikiLocalConfig}";
> +        DOKUWIKI_PLUGINS_LOCAL_CONFIG = "${dokuwikiPluginsLocalConfig}";
> +        DOKUWIKI_USERS_AUTH_CONFIG = if (cfg.users != null) then "${dokuwikiUsersAuthConfig}" else "${cfg.usersFile}";
> +      };
> +
> +      settings = {
> +        "listen" = "/var/run/phpfpm/phpfpm.sock";

What is the purpose of forcing this value?
