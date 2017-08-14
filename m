From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Mon, 14 Aug 2017 15:15:40 +0000
Message-ID: <28252.rc132977914@nixpkgs.nixlore.dev>
In-Reply-To: <28252.rc132943526@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.rc132943526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r132977914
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

I think `path` is okay, it's just a string that begins with a slash: https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/lib/types.nix#L167 It's a little unfortunate that the name is overloaded (I too tend to think of store paths in this context).
