From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: init module
Date: Wed, 05 Dec 2018 08:22:10 +0000
Message-ID: <51474.rc238966701@nixpkgs.nixlore.dev>
In-Reply-To: <51474.rc238614633@nixpkgs.nixlore.dev>
References: <51474@nixpkgs.nixlore.dev> <51474.rc238614633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51474#discussion_r238966701
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,23 @@
> [...]
> +        type = types.bool;
> +        description = "Enable KDE Connect and configure the firewall for it.";
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.programs.kdeconnect.enable {
> +    environment.systemPackages = [ pkgs.kdeconnect ];

I have been running a patched version of kdeconnect that actually uses dbus for activation and then starting the systemd unit rather than having the binary be spawned directly by dbus. I really should polish that and submit a PR....
