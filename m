From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:28:27 +0000
Message-ID: <71105.rc334393823@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334381688@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334381688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334393823
X-GitHub-Login: danderson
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

Good point!

IMO, it's still easy to debug with `systemctl restart pppd-name`, so having `pppd` or the wrapper in `systemPackages` is just more noise for nothing. And it's easier to add it later if we're wrong, than to remove it and potentially break someone who depends on it. So I propose we start without adding to `systemPackages`, and see how that goes.
