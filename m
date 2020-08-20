From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 13:24:37 +0000
Message-ID: <49413.rc473968290@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473924439@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473924439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r473968290
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.etc = {
> +      "epgstation/operatorLogConfig.json".text = builtins.toJSON logConfig;
> +      "epgstation/serviceLogConfig.json".text = builtins.toJSON logConfig;
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      # port (serverPort + 1) is used for websockets

Epgstation listens on a total of 2 ports, one for HTTP and one for websockets. It needs both for the webapp to function.
