From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 11 Nov 2019 17:29:54 +0000
Message-ID: <73223.rc344824320@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r344824320
X-GitHub-Login: Izorkin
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

Are these options not required? - `[ "CAP_NET_BIND_SERVICE" "CAP_SETGID" "CAP_SETUID" "CAP_SYS_RESOURCE" ];`
