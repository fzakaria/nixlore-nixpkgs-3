From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 12:03:03 +0000
Message-ID: <36927.rc175256090@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175017440@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175017440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175256090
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

That seems to fix the race, but now the output format is changed for everyone. I regularly look at the human readable --stats output. That won't work with this change. (I also expected this to silence all log output from borg, but things from --list --verbose goes to stderr it seems.)
