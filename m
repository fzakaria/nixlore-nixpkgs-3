From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 13:59:15 +0000
Message-ID: <84608.rc404831113@nixpkgs.nixlore.dev>
In-Reply-To: <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404831113
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -115,8 +134,16 @@ in {
> [...]
> +          assertions = mapAttrsToList (n: v: {
> +            assertion = v.restartOnChange -> !v.reloadOnChange;
> +            message = ''
> +              If ${n}.nspawn is supposed to be restarted on config change, it can't
> +              be reloaded at the same time!
> +            '';
> +          }) cfg;
> +          systemd.targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);

Not sure if we should do this by default.
