From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 11 Nov 2019 17:35:46 +0000
Message-ID: <73223.rc344826573@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc344824320@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc344824320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r344826573
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -269,8 +299,12 @@ in {
> [...]
> -          RuntimeDirectory = "phpfpm";
> -          RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
> +          User = poolOpts.user;
> +          Group = poolOpts.group;
> +          RuntimeDirectory = "phpfpm-${pool}";
> +          RuntimeDirectoryMode = "0750";
> +          AmbientCapabilities = [ "CAP_CHOWN" ];
> +          CapabilityBoundingSet = [ "CAP_CHOWN" ];

- `CAP_NET_BIND_SERVICE` is just for binding on ports below 1024 so not required
- `CAP_SETGID` and `CAP_SETUID` don't seem to be required if `CAP_CHOWN` is provided, but I have only done minimal testing
- `CAP_SYS_RESOURCE` does not sound like it is required, see man page
