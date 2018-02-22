From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 19:24:46 +0000
Message-ID: <35355.rc170066202@nixpkgs.nixlore.dev>
In-Reply-To: <35355.patch.f3728987d6c3@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev> <35355.patch.f3728987d6c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#discussion_r170066202
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -78,7 +77,9 @@ in
>  
>    ###### implementation
>  
> -  config = mkIf config.sound.enable {
> +  config = {
> +      sound.enable = mkDefault !(versionAtLeast config.system.stateVersion "18.03")
> +    } // mkIf config.sound.enable {

I'm not sure, but you _might_ need to wrap the `mkIf config.sound.enable { ... }` in `(...)`.
