From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Thu, 17 Aug 2017 14:17:48 +0000
Message-ID: <28252.rc133725750@nixpkgs.nixlore.dev>
In-Reply-To: <28252.rc132943526@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.rc132943526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r133725750
X-GitHub-Login: joachifm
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

As is, there should be no difference as far as `types.path` is concerned. The check would accept both.
