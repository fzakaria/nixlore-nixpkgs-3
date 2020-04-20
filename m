From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 20 Apr 2020 14:24:25 +0000
Message-ID: <85613.rc411420899@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r411420899
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +          extraConfig = ''
> +            include ${pkgs.nginx}/conf/scgi_params;
> +            scgi_pass unix:${cfg.rpcSocket};
> +          '';
> +        };
> +
> +        services.rtorrent.configText = ''
> +          schedule = scgi_group,0,0,"execute.nothrow=chown,\":nginx\",(cfg.rpcsock)"

This is dirty but I need a way to make rtorrent's rpc socket accessible by nginx if `exposeInsecureRPC2mount` is set. This would get overwritten if someone use `mkForce` to set it's rtorrent's `configText`. Maybe I should use some systemd post start hook to chown the socket.
