From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zabbix-agent 3.4
Date: Mon, 07 May 2018 20:12:03 +0000
Message-ID: <39925.rc186535206@nixpkgs.nixlore.dev>
In-Reply-To: <39925.rc186253230@nixpkgs.nixlore.dev>
References: <39925@nixpkgs.nixlore.dev> <39925.rc186253230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39925#discussion_r186535206
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13002,6 +13002,7 @@ with pkgs;
>  
>    zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
>    zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
> +  zabbix34 = callPackage ../servers/monitoring/zabbix/3.4.nix { };

@matthewbauer  Hi, thanks for taking a look into this. I know that zabbix server is compatible with zabbix agent with lower versions, (we actually have an Amazon linux zabbix server (3.4) communicating with nixos servers that has the agent version 2.2 (https://www.zabbix.com/documentation/3.4/manual/appendix/compatibility) .  For the other way around i don't believe it is the case, and even if it is the case people strongly advise against it. Not sure if it is possible to upgrade the default Zabbix server and agent to 3.4 ?
