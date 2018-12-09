From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] mpd: 0.20.23 -> 0.21.3
Date: Sun, 09 Dec 2018 08:48:14 +0000
Message-ID: <51766.rc240028579@nixpkgs.nixlore.dev>
In-Reply-To: <51766.rc240028482@nixpkgs.nixlore.dev>
References: <51766@nixpkgs.nixlore.dev> <51766.rc240028482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51766#discussion_r240028579
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -144,6 +146,7 @@ in {
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.mpd ];

Not _strictly_ required but it installs the man pages and the documentation which I thought might be useful.
