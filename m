From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 14 May 2019 21:01:04 +0000
Message-ID: <61312.rc283998572@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r283998572
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,159 @@
> [...]
> +    # TSM needs a HOME dir to store certificates.
> +    environment.HOME = "/var/lib/${serviceConfig.StateDirectory}/home";
> +    serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/mkdir --parents $HOME";
> +    # for exit status description see
> +    # https://www.ibm.com/support/knowledgecenter/en/SSEQVQ_8.1.7/client/c_sched_rtncode.html
> +    serviceConfig.SuccessExitStatus = "4 8";
> +    serviceConfig.ExecStart = "${tsmPkg}/bin/dsmc backup";
> +    serviceConfig.StateDirectory = etcDir;

This will create `/var/lib/tsm-client`.

Can you explain a bit what lands where, and why `HOME` is set like above?
