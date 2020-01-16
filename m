From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 22:02:33 +0000
Message-ID: <77830.rc367673481@nixpkgs.nixlore.dev>
In-Reply-To: <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367673481
X-GitHub-Login: mmahut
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

Why do we need nginx as a system user?
