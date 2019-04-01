From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Mon, 01 Apr 2019 15:57:12 +0000
Message-ID: <58552.rc270937816@nixpkgs.nixlore.dev>
In-Reply-To: <58552.rc270692034@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.rc270692034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r270937816
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,9 +60,93 @@ in {
> [...]
> +          description = ''
> +            The directory where deluge will create files.
> +          '';
> +        };
> +
> +        authFile = mkOption {
> +          type = types.nullOr types.path;
> +          default = null;

Yes I get this error in that case. Is it ok to leave that error as is, leaving the user finding why it fail?
