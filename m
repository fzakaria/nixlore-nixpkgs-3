From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 21:29:03 +0000
Message-ID: <48423.rc234788112@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234788112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,94 @@
> [...]
> +        KillMode = "control-group";
> +        KillSignal = "SIGTERM";
> +        CPUShares = 128;
> +        StartupCPUShares = 256;
> +        BlockIOWeight = 100;
> +        StartupBlockIOWeight = 250;
> +        IOSchedulingClass = "idle";
> +        IOSchedulingPriority = 7;

Where do these values come from? If it comes from an upstream file, you could link it here.
