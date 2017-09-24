From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add modules for tinydns and dnscache from djbdns
Date: Sun, 24 Sep 2017 14:21:22 +0000
Message-ID: <29450.rc140657732@nixpkgs.nixlore.dev>
In-Reply-To: <29450.rc140655562@nixpkgs.nixlore.dev>
References: <29450@nixpkgs.nixlore.dev> <29450.rc140655562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29450#discussion_r140657732
X-GitHub-Login: Mic92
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

It does it itself also because it binds port 53.
