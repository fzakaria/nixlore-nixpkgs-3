From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] NixOS: Add networking.rini module
Date: Wed, 02 May 2018 07:40:35 +0000
Message-ID: <39691.rc185414280@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691#discussion_r185414280
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rina.nix b/nixos/modules/services/networking/rina.nix
> @@ -0,0 +1,185 @@
> [...]
> +      extraModulePackages = [ kernel.irati ];
> +    };
> +
> +    systemd.services.rina-ipcm = {
> +      description = "RINA IPC Manager Daemon";
> +
> +      before = [ "network.target" ];
> +      wants = [ "network.target" ];

You don't need this - multi-user will bring in network.target so you just need to position yourself before it (like you do in the earlier line).
