From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mptcp: multipath TCP module
Date: Wed, 04 Sep 2019 08:44:47 +0000
Message-ID: <68092.rc320641218@nixpkgs.nixlore.dev>
In-Reply-To: <68092.patch.aa4c1298c690@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev> <68092.patch.aa4c1298c690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092#discussion_r320641218
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/default.nix b/nixos/modules/services/networking/mptcp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +        "net.mptcp.mptcp_scheduler" = cfg.scheduler;
> +        "net.mptcp.mptcp_path_manager" = cfg.pathManager;
> +        "net.ipv4.tcp_congestion_control" = "olia";
> +      };
> +    }
> +
> +    (mkIf (!config.networking.networkmanager.enable) {
> +      warnings = [ "You have `networkmanager` disabled. Expect things to break." ];

Maybe mention that this warning was caused by enabling mptcp. This is not apparent in the message alone.
