From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Wed, 06 Mar 2019 14:26:22 +0000
Message-ID: <56423.rc262962776@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262962776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +        Type = "simple";
> +        ExecStart = ''
> +          ${cfg.package}/bin/unitd --control 'unix:/run/unit/control.unit.sock' --pid '/run/unit/unit.pid' \
> +                                   --log '${cfg.logDir}/unit.log' --state '${cfg.stateDir}' --no-daemon \
> +                                   --user 'nobody' --group 'nogroup'
> +        '';
> +        RuntimeDirectory = "unit";
> +        RuntimeDirectoryMode = "0755";

That's the default as well, no need to set it. Same with `Type = "simple"`. We don't set defaults usually, even when they're set upstream (I guess upstream just didn't know they're defaults).
