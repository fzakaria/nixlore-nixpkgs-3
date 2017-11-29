From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system wide pulseaudio: allow non-root access
Date: Wed, 29 Nov 2017 07:11:42 +0000
Message-ID: <32044.rc153707078@nixpkgs.nixlore.dev>
In-Reply-To: <32044.patch.045d4a26c69a@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev> <32044.patch.045d4a26c69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044#discussion_r153707078
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -254,24 +254,35 @@ in {
>        };
>      })
>  
> -    (mkIf systemWide {
> +    (mkIf systemWide (let
> +      cookiePath = "${stateDir}/.config/pulse/cookie";

Put this line below `stateDir =`, there is no need for the extra `let`.
