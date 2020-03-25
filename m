From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 22:17:41 +0000
Message-ID: <83287.rc398204351@nixpkgs.nixlore.dev>
In-Reply-To: <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.patch.67178ebe23aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r398204351
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,210 @@
> [...]
> +            ExecStart="${cfg.package}/bin/rtorrent -n -o system.daemon.set=true -o import=${rtorrentConfigFile}";
> +            RuntimeDirectory = "rtorrent";
> +            RuntimeDirectoryMode = 750;
> +          };
> +        };
> +      };
> +
> +      tmpfiles.rules = [ "d ${cfg.dataDir} 0750 ${cfg.user} ${cfg.group} -" ];

```suggestion
      tmpfiles.rules = [ "d '${cfg.dataDir}' 0750 ${cfg.user} ${cfg.group} -" ];
```
