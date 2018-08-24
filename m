From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 00:19:22 +0000
Message-ID: <44842.rc212492686@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209245579@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209245579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212492686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ zConfFile ];
> +
> +      preStart = ''
> +        # Ensure folder exists or create it and permissions are correct
> +        mkdir -p ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chmod 750 ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chown -R zeronet:zeronet ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}

Not every reviewer knows about everything. I think ids.nix should be avoided if possible, and apparently it's indeed not needed with this.
