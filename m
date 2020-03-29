From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sun, 29 Mar 2020 11:37:41 +0000
Message-ID: <83479.rc399784905@nixpkgs.nixlore.dev>
In-Reply-To: <83479.rc399656447@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.rc399656447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399784905
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -0,0 +1,69 @@
> [...]
> +        path = [ cfg.package ];
> +        environment = {
> +          ETESYNC_LISTEN_ADDRESS = cfg.host;
> +          ETESYNC_LISTEN_PORT = toString cfg.port;
> +          ETESYNC_URL = cfg.apiUrl;
> +          ETESYNC_DATA_DIR = "/var/lib/etesync-dav";
> +        };
> +

I was actually referring to `systemd` options, but ssl options sound great too :+1:
