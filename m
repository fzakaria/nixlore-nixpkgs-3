From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 06 Jul 2018 08:39:17 +0000
Message-ID: <41261.rc200586417@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc193280807@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc193280807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r200586417
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cfg  = config.programs.mininet;
> +
> +  # pyEnv = pkgs.python.withPackages(ps: [ ps.mininet-python ]);
> +
> +  generatedPath = with pkgs; makeSearchPath "bin"  [
> +    # mn will stop if no telnet is available
> +    # telnet
> +    iperf ethtool iproute socat

telnet is called by the python mn binary
