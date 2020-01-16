From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 23:10:13 +0000
Message-ID: <77830.rc367696616@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc367671681@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc367671681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367696616
X-GitHub-Login: 1000101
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

> Thanks for writing this module. Writing this was on my todo list but I hadn't got around to it yet.
> 
> I was going to write this to use `services.httpd` instead of `nginx`, though. Maybe this is a good opportunity to have a module support both thinking

Thanks for the review, I really do appreciate it! And sorry if this implementation is not up to par, I am more than happy for every suggestion. Still learning a lot and this is my first attempt on a module :). Regarding httpd - this will require further time as I don't use it regularly.
