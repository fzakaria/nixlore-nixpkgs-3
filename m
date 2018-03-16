From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Fri, 16 Mar 2018 07:54:55 +0000
Message-ID: <36927.rc175017440@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175017440
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,510 @@
> [...]
> +              Shell commands to run after
> +              <command>borg create</command>.
> +            '';
> +            default = "";
> +            example = ''
> +              # In case you want to be able to distinguish failed backups
> +              # (and those during which a warning occurred)
> +              borg rename "::$archiveName" "$archiveName-success"

Is the script run with "set -e"? If so, that means postCreate will not be called on error. What I want to do is have the archive named "*-unsuccessful" in case of error, and that seems not possible with postCreate. What I could do is use postHook, but we'd need to document that the exit status is available in the shell variable "$exit_status" (and update the example).
