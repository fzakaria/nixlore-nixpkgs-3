From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 04:44:30 +0000
Message-ID: <59742.rc276077358@nixpkgs.nixlore.dev>
In-Reply-To: <59742.rc275968289@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev> <59742.rc275968289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#discussion_r276077358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -4,6 +4,7 @@ with lib;
>  
>  let
>    cfg = config.programs.light;
> +  light = if cfg.devicePath != null then "${pkgs.light}/bin/light -s ${cfg.devicePath}" else "${pkgs.light}/bin/light";

@Synthetica9 Applied, thanks!
