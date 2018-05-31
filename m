From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 06:00:09 +0000
Message-ID: <41261.rc191996027@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc191991889@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc191991889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r191996027
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,33 @@
> [...]
> +      telnet # mn will stop if no telnet is available
> +      ethtool iproute socat
> +    ];
> +
> +    security.wrappers = {
> +      mnexec.source = "${pkgs.mininet}/bin/mnexec";
> +      # I still have to run it with sudo
> +      # mn.source = "${pyEnv}/bin/mn";

mn is called by the python bindings when necessary so it is not necessary.
