From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 14:47:57 +0000
Message-ID: <58552.rc287393326@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287393326
X-GitHub-Login: infinisil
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

Why should this be `0700`? I think `0770` should be fine, which is also what it was previously. The `auth` file's permissions lie in the creators hands. They could e.g. give `/var/keys/deluge-auth` 0700 permissions to protect it.
