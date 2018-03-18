From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 19:26:37 +0000
Message-ID: <36927.rc175300590@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175295894@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175295894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175300590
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

I think the best solution is an option called `allowSubRepos`. Do you think it should be `true` or `false` by default?
