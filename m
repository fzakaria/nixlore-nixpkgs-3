From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 16:14:36 +0000
Message-ID: <58552.rc287427602@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc287393326@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc287393326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287427602
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> +        };
> +      };
>      };
>    };
> 
>    config = mkIf cfg.enable {
> 
> +    systemd.tmpfiles.rules = [ "d '${configDir}' 0700 deluge deluge" ]

You guessed it right it was to protect the credentials. I taught it was more foolproof that way. I changed it to the requested `0770`.
