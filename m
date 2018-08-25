From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Sat, 25 Aug 2018 00:29:45 +0000
Message-ID: <44842.rc212781162@nixpkgs.nixlore.dev>
In-Reply-To: <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212781162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,102 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ zConfFile ];
> +
> +      preStart = ''
> +        # Ensure folder exists or create it and permissions are correct
> +        mkdir -p ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chmod 750 ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chown zeronet:zeronet ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}

I did change this to only chown the top directory, non-recursively, for startup time reasons.
Will this be a problem without static uid/gid?
