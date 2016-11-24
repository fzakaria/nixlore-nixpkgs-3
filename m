From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Infinoted service: create service
Date: Thu, 24 Nov 2016 22:13:42 +0000
Message-ID: <20690.rc89549234@nixpkgs.nixlore.dev>
In-Reply-To: <20690.rc89548072@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev> <20690.rc89548072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690#discussion_r89549234
X-GitHub-Login: the-kenny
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

Note that you should add this user to `nixos/modules/misc/ids.nix` so it gets a stable ID
