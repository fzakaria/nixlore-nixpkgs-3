From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid service: initial service based on default config
Date: Mon, 10 Jul 2017 08:40:07 +0000
Message-ID: <27256.rc126363108@nixpkgs.nixlore.dev>
In-Reply-To: <27256.patch.2ed89eddf3b8@nixpkgs.nixlore.dev>
References: <27256@nixpkgs.nixlore.dev> <27256.patch.2ed89eddf3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27256#discussion_r126363108
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
> @@ -0,0 +1,169 @@
> [...]
> +        mkdir -p "/var/log/squid"
> +        chown squid:squid "/var/log/squid"
> +      '';
> +      serviceConfig = {
> +        Type="forking";
> +        PIDFile="/run/squid.pid";
> +        PermissionsStartOnly = true;
> +        ExecStart  = "${pkgs.squid}/bin/squid -YCs -f ${squidConfig}";

Use `lib.escapeShellArg`
