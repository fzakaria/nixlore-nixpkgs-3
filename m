From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Sun, 03 Feb 2019 17:49:03 +0000
Message-ID: <53463.rc253311939@nixpkgs.nixlore.dev>
In-Reply-To: <53463.rc250773122@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.rc250773122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r253311939
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,146 @@
> [...]
> +          ]
> +          ++ concatMap (p: [ "--include" p ]) cfg.include
> +          ++ concatMap (p: [ "--exclude" p ]) cfg.exclude
> +          ++ cfg.extraFlags)}
> +      '';
> +
> +      environment = {
> +        GNUPGHOME=stateDirectory;

Duplicity uses GPG which stores files in the home directory, but it's read only. I think that the state directory is a good fit.
I replaced GNUPGHOME by HOME (it supersedes it).
