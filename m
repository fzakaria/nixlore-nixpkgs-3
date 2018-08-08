From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Wed, 08 Aug 2018 21:06:41 +0000
Message-ID: <44203.rc208735933@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc207860010@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc207860010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r208735933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -89,6 +89,34 @@ with lib;
> [...]
> +          type = with types; nullOr str;
> +          default = null;
> +          description = ''
> +            A command that produces a list of files to back up.  The
> +            results of this command are piped to a temporary file,
> +            which is then given to the '--files-from' option.
> +          '';
> +          example = "find /home/matt/git -type d -name .git";

ok. So you want the `--include` flag then?
