From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:44:19 +0000
Message-ID: <59342.rc276116054@nixpkgs.nixlore.dev>
In-Reply-To: <59342.rc275995117@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.rc275995117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276116054
X-GitHub-Login: memberbetty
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

I don't use NetworkManager, but I might switch because of this change. 

Is there a reason to not enable this by default for everyone?
