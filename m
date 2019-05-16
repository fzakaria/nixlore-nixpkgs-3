From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:55:54 +0000
Message-ID: <61312.rc284604649@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284604649
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +      tcpserveraddress  ${cfg.server}
> +      tcpport  ${builtins.toString cfg.port}
> +      nodename  ${cfg.node}
> +      passwordaccess  ${if cfg.generatePwd then "generate" else "prompt"}
> +      inclexcl  ${pkgs.writeText "dsm.sys-inclexcl" cfg.includeExclude}
> +    compression  yes
> +    passworddir  /var/lib/tsm-client/password/
> +    errorlogname  /var/log/tsm-client.log

Can this be configured to log via syslog or to stdout/stderr instead?

That way, we wouldn't need to worry about rotating the logs, and could easily look at the logs from the systemd journal (and handle log forwarding there as well, if desired).
