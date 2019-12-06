From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Fri, 06 Dec 2019 22:08:38 +0000
Message-ID: <75103.rc355051379@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355051379
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    systemd.sockets.spacecookie = {
> +      description = "Socket for the Spacecookie Gopher Server";
> +      wantedBy = [ "sockets.target" ];
> +      listenStreams = [ "[::]:${toString cfg.port}" ];
> +      socketConfig.BindIPv6Only = "both";
> +      socketConfig.SocketUser = cfg.user;
> +      socketConfig.SocketGroup = cfg.user;

`SocketMode` defaults to `0666` - is this what you want?
