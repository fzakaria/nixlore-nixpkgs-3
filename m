From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Fri, 15 May 2020 07:46:06 +0000
Message-ID: <87867.rc425624838@nixpkgs.nixlore.dev>
In-Reply-To: <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev> <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#discussion_r425624838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -158,11 +158,28 @@ in {
> [...]
> -        RuntimeDirectoryMode = "0755";
>          # Performance
>          LimitNOFILE = "30000";
> +        # Runtime directory and mode
> +        RuntimeDirectory = "netdata";
> +        RuntimeDirectoryMode = "0750";
> +        # State directory and mode
> +        StateDirectory = "netdata";

There are some tmpfiles rules above that should be deleted as they duplicate this.
