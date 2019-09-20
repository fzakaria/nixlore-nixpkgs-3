From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Fri, 20 Sep 2019 20:29:03 +0000
Message-ID: <68604.rc326791436@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326791436
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +      description = "ttyd Web Server Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "sshd.service" ];
> +      after = [ "sshd.service" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cmd}";

This makes the service run as root which is no good (https://github.com/NixOS/nixpkgs/issues/11908), try to use `DynamicUser`, might need something like `AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ]`
