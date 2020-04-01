From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modules/hyperv-guest: improvements
Date: Wed, 01 Apr 2020 08:12:37 +0000
Message-ID: <83928.rc401432320@nixpkgs.nixlore.dev>
In-Reply-To: <83928.patch.5b28292c8076@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev> <83928.patch.5b28292c8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928#discussion_r401432320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -132,27 +372,40 @@ in
> [...]
>          wantedBy = [ "multi-user.target" ];
>          after = [ "network.target" ];
> +        bindsTo = [ "xrdp.service" ];
>          description = "xrdp session manager";
>          restartIfChanged = false; # do not restart on "nixos-rebuild switch". like "display-manager", it can have many interactive programs as children
> +        preStart = ''
> +          # create run directory
> +          mkdir -p /run/xrdp

serviceConfig.RuntimeDirectory = "xrdp";
