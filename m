From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add modules for tinydns and dnscache from djbdns
Date: Sun, 24 Sep 2017 12:40:06 +0000
Message-ID: <29450.rc140655562@nixpkgs.nixlore.dev>
In-Reply-To: <29450.patch.1b7e5eaa7924@nixpkgs.nixlore.dev>
References: <29450@nixpkgs.nixlore.dev> <29450.patch.1b7e5eaa7924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29450#discussion_r140655562
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -0,0 +1,86 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf config.services.dnscache.enable {
> +    environment.systemPackages = [ pkgs.djbdns ];
> +    users.extraUsers.dnscache = {};

Is the dnscache service supposed to run as this user? If so, add `serviceConfig.User = "dnscache"` to the unit definition below. I expect it then needs `PermissionsStartOnly = true` as well for the `preStart` script to work.
