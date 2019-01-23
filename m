From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Wed, 23 Jan 2019 11:48:46 +0000
Message-ID: <48740.rc250161349@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r250161349
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,138 @@
> [...]
> +          PermissionsStartOnly = true;
> +          Nice = cfg.nice;
> +          IOSchedulingClass = cfg.ioSchedulingClass;
> +          IOSchedulingPriority = cfg.ioSchedulingPriority;
> +        };
> +
> +        preStart = ''
> +          mkdir -p /var/run/mirakurun

this can be left to systemd with `RuntimeDirectory=mirakurun` if you prefer. (/var/run is a symlink to /run on my system)
