From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Wed, 06 Feb 2019 18:53:56 +0000
Message-ID: <55320.rc254403619@nixpkgs.nixlore.dev>
In-Reply-To: <55320.patch.524e26c69a21@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev> <55320.patch.524e26c69a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#discussion_r254403619
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -687,7 +691,7 @@ in {
>          WorkingDirectory = cfg.dataDir;
>          PermissionsStartOnly = true;
>          ExecStart = ''
> -          ${cfg.package}/bin/homeserver \
> +          ${python.interpreter} -m synapse.app.homeserver \

This should probably be squashed into the commit that removed the script.
