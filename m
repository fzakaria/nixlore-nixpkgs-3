From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Infinoted service: create service
Date: Thu, 24 Nov 2016 21:47:21 +0000
Message-ID: <20690.rc89548072@nixpkgs.nixlore.dev>
In-Reply-To: <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev> <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690#discussion_r89548072
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
> @@ -0,0 +1,156 @@
> [...]
> +      description = ''
> +        What to call the primary group of the dedicated user under which infinoted is run
> +      '';
> +    };
> +  };
> +
> +  config = mkIf (cfg.enable) {
> +    users.extraUsers = optional (cfg.user == "infinoted")

How does the daemon switch to this user? Looks like it will run as root.
