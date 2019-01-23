From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Wed, 23 Jan 2019 18:57:44 +0000
Message-ID: <48740.rc250328040@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r250328040
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +        ioSchedulingClass = mkOption {
> +          type = types.enum [ "none" "realtime" "best-effort" "idle" ];
> +          default = "realtime";
> +          description = "IO scheduling class for Mirakurun.";
> +        };
> +
> +        ioSchedulingPriority = mkOption {

No need to have options for these, users can set them directly through the systemd unit (nice, ioScheduling{Class,Priority})
