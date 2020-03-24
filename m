From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Tue, 24 Mar 2020 21:05:29 +0000
Message-ID: <83287.rc397460493@nixpkgs.nixlore.dev>
In-Reply-To: <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397460493
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +            Restart = "on-failure";
> +            WorkingDirectory = cfg.dataDir;
> +            ExecStart="${cfg.package}/bin/rtorrent -n -o system.daemon.set=true -o import=${rtorrentConfigFile}";
> +          };
> +        };
> +      };
> +
> +      tmpfiles.rules = [ "d /run/rtorrent 0750 ${cfg.user} ${cfg.group} -" ];

Use `systemd` `RuntimeDirectory` and `RuntimeDirectoryMode` instead please.
