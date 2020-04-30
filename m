From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: use global proxy config in systemd-importd
Date: Thu, 30 Apr 2020 15:27:51 +0000
Message-ID: <75487.rc418096016@nixpkgs.nixlore.dev>
In-Reply-To: <75487.patch.7915dc737ca7@nixpkgs.nixlore.dev>
References: <75487@nixpkgs.nixlore.dev> <75487.patch.7915dc737ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75487#discussion_r418096016
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -990,6 +992,7 @@ in
>      systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
>      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
>      systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.mount" ];
> +    systemd.services.systemd-importd.environment = proxy_env;

How does this work with other services that also need to go via the proxy?

Like `systemd-resolved` doing DNS over TCP through the proxy?

Other, non-systemd services seem to set this as well - so here we might just want to set it for both `systemd-importd` and `systemd-resolved`. Also, we should pad this with a newline and add a comment explaining this configures proxies, if they're set.
