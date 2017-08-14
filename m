From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Mon, 14 Aug 2017 12:56:51 +0000
Message-ID: <28252.rc132943301@nixpkgs.nixlore.dev>
In-Reply-To: <28252.patch.6ef2385deffb@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.patch.6ef2385deffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r132943301
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -62,6 +60,14 @@ in {
>          '';
>        };
>  
> +      playlistDirectory = mkOption {
> +        type = types.path;
> +        default = "${cfg.dataDir}/playlists";

The problem here is that if the user changes `dataDir`, the nixos manual will get rebuilt.

You should add `defaultText = ''''${dataDir}/playlists'';` to fix this.
