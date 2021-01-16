From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sat, 16 Jan 2021 11:11:47 +0000
Message-ID: <85613.rc558841163@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc436960119@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc436960119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r558841163
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +          You are using exposeInsecureRPC2mount without using basic auth on the virtual host. The exposed rpc mount allow for remote command execution.
> +
> +          Please make sure it is not accessible from the outside.
> +        '');
> +
> +      systemd = {
> +        services = {
> +          rtorrent.path = getPluginDependencies cfg.plugins;

I'm not sure what the issue is here, I don't get any error without it.
