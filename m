From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 21:12:03 +0000
Message-ID: <76063.rc360576492@nixpkgs.nixlore.dev>
In-Reply-To: <76063.rc360353930@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.rc360353930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360576492
X-GitHub-Login: chkno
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

This is necessary to get xidlehook-client in $PATH, which is the equivalent of xscreensaver-command & is used for things like lock-now keyboard shortcuts.
