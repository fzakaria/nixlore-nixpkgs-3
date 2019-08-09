From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 18:57:10 +0000
Message-ID: <66399.rc312610014@nixpkgs.nixlore.dev>
In-Reply-To: <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312610014
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,117 @@
> [...]
> +        User = config.users.users.metabase.name;
> +        Group = config.users.groups.metabase.name;
> +        ExecStart = "${pkgs.metabase}/bin/metabase";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.listen.port ] ++ optional cfg.ssl.enable [ cfg.ssl.port ];

-> `optional cfg.ssl.enable cfg.ssl.port;`
