From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 31 Mar 2019 23:44:18 +0000
Message-ID: <58552.rc270691404@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270691404
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -5,8 +5,48 @@ with lib;
> [...]
> +  preStart = ''
> +    cd "${homeDir}"
> +    for dir in ${escapeShellArgs directoriesToManage}; do
> +      mkdir -p "$dir"
> +      chmod 770 "$dir"
> +    done
> +    mkdir -p "${configDir}"
> +    chmod 700 "${configDir}"

Use `systemd.tmpfiles` to set up directories instead
