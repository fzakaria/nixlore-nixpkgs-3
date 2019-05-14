From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 01:02:31 +0000
Message-ID: <56279.rc283591497@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283591497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/btpd.nix b/nixos/modules/services/torrent/btpd.nix
> @@ -0,0 +1,171 @@
> [...]
> +      description = "BitTorrent Protocol Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.package ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Type = "forking";
> +        PIDFile = "${cfg.baseDir}/pid";

Usually it is preferred to run programs in the foreground instead of having them be forked. Unless there's a good reason for this, please change this. This will also have the benefit that logs will be viewable via system (the standard way on NixOS) and not some log file.
