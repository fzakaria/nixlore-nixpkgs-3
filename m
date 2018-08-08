From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Wed, 08 Aug 2018 00:57:08 +0000
Message-ID: <44203.rc208428676@nixpkgs.nixlore.dev>
In-Reply-To: <44203.rc207860010@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.rc207860010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r208428676
X-GitHub-Login: jerith666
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

I don't want to _exclude_ the `.git/` folders, I want to _include only those folders_.  (My thinking is, if it wasn't important enough to warrant a commit or a stash, it's not worth backing up.)
