From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 13 Dec 2019 01:39:16 +0000
Message-ID: <72060.rc357451539@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r357451539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,151 @@
> [...]
> +                Whether to also transfer child datasets.
> +              '';
> +            };
> +
> +            sshKey = mkOption {
> +              type = types.nullOr types.path;
> +              description = ''
> +                SSH private key file to use to login to the remote system.

Same for this setting. This one perhaps also use a mention that it defaults to the global `sshKey` setting.
