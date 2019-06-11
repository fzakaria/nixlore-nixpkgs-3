From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:10:39 +0000
Message-ID: <61312.rc292567059@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291506576@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291506576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292567059
X-GitHub-Login: Yarny0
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

I added the `services.tsmClient.service.command` option now, that should do the trick.
