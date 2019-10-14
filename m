From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:24:44 +0000
Message-ID: <71105.rc334392257@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334381688@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334381688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334392257
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    etcFiles = map mkEtc enabledConfigs;
> +    systemdConfigs = map mkSystemd enabledConfigs;
> +
> +  in {
> +    environment.etc = mkMerge etcFiles;
> +    systemd.services = mkMerge systemdConfigs;
> +  };

The only reason I would consider it is that adding `pppd` to `environment.systemPackages` won't add your wrapped version (which I'm guessing is needed to debug). It is probably fine not to have it
