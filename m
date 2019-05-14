From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 01:05:41 +0000
Message-ID: <56279.rc283591978@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.9a02d34287bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283591978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/btpd.nix b/nixos/modules/services/torrent/btpd.nix
> @@ -0,0 +1,171 @@
> [...]
> +        '';
> +      };
> +    };
> +    users.users.btpd = {
> +      group = "btpd";
> +      description = "BitTorrent protocol daemon user";
> +      home = "/var/lib/btpd";
> +      createHome = true;

Use `systemd.tmpfiles` instead for creating this directory (which should be <s>cfg.baseDir</s>`cfg.dataDir` anyways).
