From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sway: module
Date: Tue, 21 Feb 2017 04:44:52 +0000
Message-ID: <23030.rc102131688@nixpkgs.nixlore.dev>
In-Reply-To: <23030.patch.38b00a84dd71@nixpkgs.nixlore.dev>
References: <23030@nixpkgs.nixlore.dev> <23030.patch.38b00a84dd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23030#discussion_r102131688
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
> @@ -0,0 +1,39 @@
> [...]
> +            ${pkgs.sway}/bin/sway ${optionalString (cfg.configFile != null)
> +	      "-c \"${cfg.configFile}\""
> +	      } &
> +	      waitPID=$!
> +	     '';
> +	     }];
> +	     environment.systemPackages = [ pkgs.sway ];
> +	};

Indention is also pretty wild here.
