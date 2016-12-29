From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: listen on 127.0.0.1 by default
Date: Thu, 29 Dec 2016 22:37:39 +0000
Message-ID: <21505.rc94187983@nixpkgs.nixlore.dev>
In-Reply-To: <21505.patch.002f3c8760db@nixpkgs.nixlore.dev>
References: <21505@nixpkgs.nixlore.dev> <21505.patch.002f3c8760db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21505#discussion_r94187983
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -83,7 +83,7 @@ in {
>  
>          listenAddress = mkOption {
>            type = types.str;
> -          default = "any";
> +          default = "127.0.0.1";
>            description = ''
>              This setting sets the address for the daemon to listen on. Careful attention
>              should be paid if this is assigned to anything other then the default, any.

The description still refers to the old default. IMO, it would benefit from some trimming, regardless of this PR (especially the "careful attention" part; I, at least, fail to get anything useful out of it).
