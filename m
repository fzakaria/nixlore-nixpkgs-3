From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] telnetd: init module
Date: Tue, 08 May 2018 06:36:52 +0000
Message-ID: <40160.rc186628984@nixpkgs.nixlore.dev>
In-Reply-To: <40160.rc186626850@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev> <40160.rc186626850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160#discussion_r186628984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
> @@ -0,0 +1,57 @@
> [...]
> +      '';
> +    };
> +
> +  };
> +
> +  config = mkIf config.services.telnet.enable {
> +
> +    networking.firewall.allowedUDPPorts =  [ cfg.port ];

yes. ssh is the only service where we make it true by default. All other services defaults to false.
