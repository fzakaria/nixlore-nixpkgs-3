From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:16:45 +0000
Message-ID: <84608.rc404844180@nixpkgs.nixlore.dev>
In-Reply-To: <84608.rc404831113@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.rc404831113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404844180
X-GitHub-Login: arianvp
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

The upstream `systemd-nspawn@` unit has a `WantedBy=machines.target` so I think this is ok to do.
