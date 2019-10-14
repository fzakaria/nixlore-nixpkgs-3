From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:28:12 +0000
Message-ID: <71105.rc334393706@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334393706
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,141 @@
> [...]
> +          #
> +          # For the same reason, we can't set PrivateUsers=true, because
> +          # all instances need to run as the same user to access the
> +          # multilink database.
> +          RuntimeDirectory = "pppd";
> +          RuntimeDirectoryPreserve = true;
> +        };
> +        wantedBy = optional peerCfg.autostart "multi-user.target";

I think I would prefer `wantedBy = mkIf peerCfg.autostart [ "multi-user.target" ]` but your call
