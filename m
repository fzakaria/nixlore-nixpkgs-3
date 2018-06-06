From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Wed, 06 Jun 2018 03:18:04 +0000
Message-ID: <41261.rc193280807@nixpkgs.nixlore.dev>
In-Reply-To: <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r193280807
X-GitHub-Login: Mic92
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

There is no telnet in the list here. All mnexec should be rather wrapped in the package itself.
