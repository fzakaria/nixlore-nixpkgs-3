From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Sun, 04 Mar 2018 11:13:16 +0000
Message-ID: <36248.rc172045098@nixpkgs.nixlore.dev>
In-Reply-To: <36248.patch.b731d824bb3e@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev> <36248.patch.b731d824bb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#discussion_r172045098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mycroft.nix b/nixos/modules/services/misc/mycroft.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    hardware.pulseaudio.systemWide = lib.mkIf cfg.applianceMode true;
> +
> +    systemd = {
> +      packages = with pkgs; [ mycroft ];
> +      targets.mycroft.wantedBy = lib.mkIf cfg.applianceMode [ "multi-user.target" ];

If I understand it correctly, nothing is run if `services.mycroft.enable = true`. What's the purpose of having two "enable" options, then?
