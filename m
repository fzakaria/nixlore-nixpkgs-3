From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanod | nixos/nanod: init at 20.0
Date: Sun, 08 Mar 2020 12:52:30 +0000
Message-ID: <80161.rc389366589@nixpkgs.nixlore.dev>
In-Reply-To: <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev> <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161#discussion_r389366589
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nanod.nix b/nixos/modules/services/networking/nanod.nix
> @@ -0,0 +1,106 @@
> [...]
> +    systemd.services.nanod = {
> +      description = "NANO node daemon";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        cp ${nodeConfig} ${cfg.dataDir}/config-node.toml
> +        cp ${rpcConfig} ${cfg.dataDir}/config-rpc.toml

No command line option to pass these files in?
