From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Fri, 16 Mar 2018 10:41:47 +0000
Message-ID: <36927.rc175051737@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175017440@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175017440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175051737
X-GitHub-Login: dotlambda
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

Yes it is run with the `-e` option:
https://github.com/NixOS/nixpkgs/blob/b7e51bf4ffb57197639c8ab3c7627973538910a6/nixos/modules/system/boot/systemd.nix#L258
However, the trap already has the effect of exiting on error so the `-e` option would not be necessary.

Yes, it is possible. You can name the archive `foobar-unsuccessful` in `preHook` and remove the suffix in `postCreate`. I did not use this in the example because it involves the two options and therefore two examples.

But thinking about it, we might add a boolean option like `tagFailure` which does the following:
- The archive name used for `borg create` will have an `-unsuccessful` or `-failure` suffix (whatever you like more).
- After `borg create`, the name of the last archive is found out using `borg list`. Because this will only be done if `borg create` was successful, the found archive will indeed be the one created during the current run of the backup job.
- Remove the suffix from the found archive.

Regarding the exit status, I will add a line that the exit status it available in `$?`. But I don't think that's very helpful because you might want to know *which* part of the script failed. Maybe I should just copy you `$create_ret` etc. stuff. What do you think?
