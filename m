From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sun, 29 Mar 2020 11:33:51 +0000
Message-ID: <83479.rc399784471@nixpkgs.nixlore.dev>
In-Reply-To: <83479.rc399656447@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.rc399656447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399784471
X-GitHub-Login: matt-snider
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

I originally based that list on the [config.py](https://github.com/etesync/etesync-dav/blob/a90a1760fda7f38c8e432503adbc35c9335749b2/etesync_dav/config.py) file. 

`ETESYNC_CONFIG_DIR` is a legacy option and no longer necessary, and several of the other options could result in the files being outside of the `StateDirectory` which would also cause errors (e.g. `ETESYNC_DATABASE_FILE`, `CREDS_FILE`, etc).

As you mentioned in a previous comment, allowing SSL support would be good, so I think `SSL_CERT_FILE` and `SSL_KEY_FILE` should be added. I'll update the PR.
