From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 19:21:38 +0000
Message-ID: <36927.rc175300444@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175295894@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175295894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175300444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,567 @@
> [...]
> +    };
> +
> +  mkAuthorizedKey = cfg: appendOnly: key:
> +    let
> +      restrictedArg = "--restrict-to-repository ${escapeShellArg cfg.path}";
> +      appendOnlyArg = optionalString appendOnly "--append-only";
> +      quotaArg = optionalString (cfg.quota != null) "--storage-quota ${cfg.quota}";
> +      command = "borg serve ${restrictedArg} ${appendOnlyArg} ${quotaArg}";

You're right, there's not much use in `--restrict-to-repository` for restricting repository access. However, I think `--restrict-to-path` makes `--storage-quota` useless.

No, we can't leave out the dot:
```
$ BORG_REPO="machine:" borg create ::archive path
Repository /home/user/machine: does not exist.
```
