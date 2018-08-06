From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restic fixes: pruning, process substitution
Date: Mon, 06 Aug 2018 11:38:22 +0000
Message-ID: <44203.rc207860944@nixpkgs.nixlore.dev>
In-Reply-To: <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
References: <44203@nixpkgs.nixlore.dev> <44203.patch.0a2c4f2379a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44203#discussion_r207860944
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -89,6 +89,34 @@ with lib;
> [...]
> +
> +        dynamicFilesFromCmd = mkOption {
> +          type = with types; nullOr str;
> +          default = null;
> +          description = ''
> +            A command that produces a list of files to back up.  The
> +            results of this command are piped to a temporary file,
> +            which is then given to the '--files-from' option.

The temporary file is just an implementation detail:

```
A command that outputs paths to backup on stdout line-separated. The output will be passed to `--files-from` of restic.
```
