From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rename sound.enableMediaKeys to sound.mediaKeys.enable and add sound.mediaKeys.volumeStep
Date: Sat, 31 Dec 2016 13:55:36 +0000
Message-ID: <21538.rc94274006@nixpkgs.nixlore.dev>
In-Reply-To: <21538.rc94269130@nixpkgs.nixlore.dev>
References: <21538@nixpkgs.nixlore.dev> <21538.rc94269130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21538#discussion_r94274006
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -54,14 +44,39 @@ in
> [...]
>      };
> 
>    };
> 
>    ###### implementation
> 
> -  config = mkIf config.sound.enable {
> +  config = mkIf config.sound.mediaKeys.enable {

Of course, sorry. Fixed in b81314a271a96006dcc76d9f86322076bd2862f1
