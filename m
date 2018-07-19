From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epmd: Introduce erlang port mapper daemon service
Date: Thu, 19 Jul 2018 13:33:29 +0000
Message-ID: <43812.rc203726953@nixpkgs.nixlore.dev>
In-Reply-To: <43812.patch.c00d17aae388@nixpkgs.nixlore.dev>
References: <43812@nixpkgs.nixlore.dev> <43812.patch.c00d17aae388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43812#discussion_r203726953
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
> @@ -0,0 +1,57 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.sockets.epmd = rec {
> +      description = "Erlang Port Mapper Daemon Activation Socket";
> +      wantedBy = [ "sockets.target" ];
> +      before = wantedBy;
> +      socketConfig = {
> +        ListenStream = "4369";
> +        BindIPv6Only = "both";

Make this dependent on ```config.networking.enableIPv6```.
