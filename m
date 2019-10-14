From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:16:48 +0000
Message-ID: <71105.rc334389213@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334381688@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334381688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334389213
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

I don't know what the custom is for NixOS. The only reason to invoke `pppd` directly is debugging a connection, but you can do that easily with `systemctl restart pppd-peer` as well. Based on that, I thought I would not pollute the system $PATH with a "useless" daemon, but it's not a strong opinion. WDYT?
