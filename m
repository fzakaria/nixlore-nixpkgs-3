From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 12:33:07 +0000
Message-ID: <76063.rc360353930@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360353930
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +        duration = if cfg.enableNotifier then cfg.notify else cfg.time * 60;
> +        command = cfg.locker;
> +      }] ++ (optional (cfg.killer != null) {
> +        duration = (cfg.killtime - cfg.time) * 60;
> +        command = cfg.killer;
> +      }));
> +
> +    environment.systemPackages = optional cfg.enable pkgs.xidlehook;

Is this needed in the system environment? E.g. do users need to call the binary themselves for some reason? If not this can be removed
