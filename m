From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sun, 24 Nov 2019 23:10:42 +0000
Message-ID: <72060.rc349954764@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340290582@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340290582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r349954764
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,129 @@
> [...]
> +        default = null;
> +        description = ''
> +          SSH private key file to use to login to remote system. Can be
> +          overridden in individual commands.
> +        '';
> +      };
> +
> +      defaultArguments = mkOption {

The name was not a good description of what that the option does. I changed it to `commonArgs` (it seems like `Args` is more common than `Arguments` in nixpkgs). I created that option because I wanted a convenient shortcut to apply arguments to all (or most, since you can disable it for a specific command with `useCommonArgs = false`) of the commands, in addition to those configured in `extraArgs`. For example, I use it to add `--no-privilege-elevation` and `--no-sync-snap` in my configuration.
