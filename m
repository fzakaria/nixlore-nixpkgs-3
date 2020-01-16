From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 22:06:05 +0000
Message-ID: <77830.rc367674843@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc367673481@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc367673481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367674843
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +      "d ${cfg.stateDir}/media_attic 0750 ${user} ${group} - -"
> +      "d ${cfg.stateDir}/media_meta 0750 ${user} ${group} - -"
> +      "d ${cfg.stateDir}/meta 0750 ${user} ${group} - -"
> +      "d ${cfg.stateDir}/pages 0750 ${user} ${group} - -"
> +      "d ${cfg.stateDir}/tmp 0750 ${user} ${group} - -"
> +    ];
> +
> +    users.users.${user} = {

A module shouldn't modify the `nginx` user in this way. If the `nginx` user should be a system user then the `nginx` module is the place to do that.
