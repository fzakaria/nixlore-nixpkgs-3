From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 15:48:03 +0000
Message-ID: <49413.rc481244566@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481244566
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.etc = {
> +      "epgstation/operatorLogConfig.json".text = builtins.toJSON logConfig;
> +      "epgstation/serviceLogConfig.json".text = builtins.toJSON logConfig;
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      # (port + 1) is used for websockets

could we instead expose two options for the two different ports and just have the websocket one be defaulted at the option level? This seems like it could lead to confusing port overlap issues.
