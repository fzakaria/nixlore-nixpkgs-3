From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 19:49:48 +0000
Message-ID: <72060.rc340290582@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340290582
X-GitHub-Login: infinisil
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

How about removing this option and `useDefaultArguments` and instead putting the default arguments as `default = [ ... ]` into `extraArguments`?
