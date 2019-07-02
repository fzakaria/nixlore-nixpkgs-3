From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 09:03:16 +0000
Message-ID: <61312.rc299377641@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r299377641
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,358 @@
> [...]
> +      environment.HOME = "/var/lib/tsm-backup";
> +      # for exit status description see
> +      # https://www.ibm.com/support/knowledgecenter/en/SSEQVQ_8.1.7/client/c_sched_rtncode.html
> +      serviceConfig.SuccessExitStatus = "4 8";
> +      # The `-se` option must come after the command.
> +      # The `-optfile` option suppresses a `dsm.opt`-not-found warning.
> +      serviceConfig.ExecStart =
> +        "${tsmClientPkg}/bin/dsmc ${cfgSvc.command} -se='${cfgSvc.servername}' -optfile=/dev/null";

Is the `dsm.opt` not-found guard still necessary?
