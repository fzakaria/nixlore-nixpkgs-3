From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:56:30 +0000
Message-ID: <61312.rc291506576@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291506576
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +      # `/var/log` would be littered with TSM log files otherwise.
> +      environment.DSM_LOG = "/var/log/tsm-backup/";
> +      # TSM needs a HOME dir to store certificates.
> +      environment.HOME = "/var/lib/tsm-backup";
> +      # for exit status description see
> +      # https://www.ibm.com/support/knowledgecenter/en/SSEQVQ_8.1.7/client/c_sched_rtncode.html
> +      serviceConfig.SuccessExitStatus = "4 8";
> +      serviceConfig.ExecStart = "${pkgs.tsm-client}/bin/dsmc backup";

Make the arguments configurable. I use `incr`, here, so this seems to depend on usage scenario. :)
Also, refer to the wrapped binary instead of the original.
