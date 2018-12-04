From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: init module
Date: Tue, 04 Dec 2018 11:18:32 +0000
Message-ID: <51474.rc238621093@nixpkgs.nixlore.dev>
In-Reply-To: <51474.rc238614633@nixpkgs.nixlore.dev>
References: <51474@nixpkgs.nixlore.dev> <51474.rc238614633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51474#discussion_r238621093
X-GitHub-Login: michaelpj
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

I don't believe you need that - at least in my experience it seems to startup automatically (in KDE at least). I think there's a dbus service?
