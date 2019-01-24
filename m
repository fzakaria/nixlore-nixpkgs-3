From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Thu, 24 Jan 2019 21:13:45 +0000
Message-ID: <53463.rc250778883@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r250778883
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,146 @@
> [...]
> +      };
> +
> +    } // optionalAttrs (cfg.frequency != null) {
> +      startAt = cfg.frequency;
> +    };
> +
> +    system.activationScripts.duplicity = ''
> +      mkdir -m 0700 -p ${escapeShellArg localTarget}

You can use the `systemd.tmpfiles` option instead to create this directory declaratively (look through nixpkgs for examples). And this should be wrapped with a check whether it's even a local target (see first comment as well).
