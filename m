From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] mpd: 0.20.23 -> 0.21.3
Date: Sun, 09 Dec 2018 08:44:13 +0000
Message-ID: <51766.rc240028482@nixpkgs.nixlore.dev>
In-Reply-To: <51766.patch.213f87b3c98c@nixpkgs.nixlore.dev>
References: <51766@nixpkgs.nixlore.dev> <51766.patch.213f87b3c98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51766#discussion_r240028482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -144,6 +146,7 @@ in {
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.mpd ];

Why is this required?
