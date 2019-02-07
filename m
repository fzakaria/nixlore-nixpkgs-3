From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Thu, 07 Feb 2019 08:53:22 +0000
Message-ID: <55320.rc254589938@nixpkgs.nixlore.dev>
In-Reply-To: <55320.rc254403619@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev> <55320.rc254403619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#discussion_r254589938
X-GitHub-Login: nyanloutre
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

what commit do you mean ?
