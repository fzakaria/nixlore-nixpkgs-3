From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Sun, 29 Jul 2018 19:01:19 +0000
Message-ID: <44203.rc205983892@nixpkgs.nixlore.dev>
In-Reply-To: <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r205983892
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -89,6 +89,20 @@ with lib;
> [...]
>            '';
>          };
> +
> +        pruneOpts = mkOption {
> +          type = types.listOf types.str;
> +          default = [];
> +          description = ''
> +            A list of options (--keep-* et al.) for 'restic forget --prune', to automatically prune old snapshots.  The 'forget' command is run *after* the 'backup' command, so keep that in mind when constructing the --keep-* options.

Can you wrap the lines here for readability in git-like tools?
