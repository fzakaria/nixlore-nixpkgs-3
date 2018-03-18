From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 19:43:48 +0000
Message-ID: <36927.rc175301104@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175295894@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175295894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175301104
X-GitHub-Login: bjornfor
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

Good point about the --storage-quota. Ok, now I think I understand why there are two --restrict-to-* options :-)

Re: the dot. I was thinking of this syntax: ```BORG_REPO="machine:repo.borg" borg create ::archive path```.

> I think the best solution is an option called allowSubRepos. Do you think it should be true or false by default?

No opinion yet. Do you plan to select the --restrict-to-* option based on allowSubRepos?
