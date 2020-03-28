From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 28 Mar 2020 12:23:44 +0000
Message-ID: <83479.rc399656447@nixpkgs.nixlore.dev>
In-Reply-To: <83479.patch.58058515a348@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.patch.58058515a348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399656447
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

There *might* be one or two more options you could from https://github.com/etesync/etesync-dav/blob/master/examples/systemd-sandbox/etesync-dav%40.service but I haven't verified that and could easily be wrong.
