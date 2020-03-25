From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Wed, 25 Mar 2020 16:37:52 +0000
Message-ID: <83301.rc398000724@nixpkgs.nixlore.dev>
In-Reply-To: <83301.rc397537461@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.rc397537461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r398000724
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/tuptime.nix b/nixos/modules/services/monitoring/tuptime.nix
> @@ -0,0 +1,81 @@
> [...]
> +          };
> +        };
> +      };
> +
> +      timers.tuptime = mkIf cfg.timer.enable {
> +        description = "the tuptime scheduled execution timer";
> +        wantedBy = [ "timers.target" ];
> +        partOf = [ "tuptime.service" ];

seems like the timer is restarted along with the service only if the timer was active already
setting the timer to be `WantedBy` the service solves this while still allowing the user to temporarily disable the timer
