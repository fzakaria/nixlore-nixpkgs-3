From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 19:44:15 +0000
Message-ID: <72060.rc340288156@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340288156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,163 @@
> [...]
> +        });
> +        default = {};
> +        description = "Templates for datasets";
> +      };
> +
> +      extraArgs = mkOption {
> +        description = "Extra arguments to pass to sanoid";
> +        type = types.separatedString " ";

`types.listOf types.str` is preferred, as it allows proper escaping of arguments, which you can then do with `lib.escapeShellArgs cfg.extraArgs` in `ExecStart`.

Same for the args in syncoid
