From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 04:30:00 +0000
Message-ID: <56279.rc283622052@nixpkgs.nixlore.dev>
In-Reply-To: <56279.rc283591114@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.rc283591114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283622052
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/btpd.nix b/nixos/modules/services/torrent/btpd.nix
> @@ -0,0 +1,171 @@
> [...]
> +        Group = cfg.group;
> +        Type = "forking";
> +        PIDFile = "${cfg.baseDir}/pid";
> +        TimeoutSec = 300;
> +        ExecStart = ''
> +          ${cfg.package}/bin/btpd \
> +              -d ${escapeShellArg cfg.baseDir} \
> +              ${optionalString (cfg.ipv4 && cfg.ipv6) "-4"} \

I've changed it to be easier to understand.
