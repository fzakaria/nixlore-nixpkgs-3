From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use systemd tmpfiles instead of preStart
Date: Thu, 19 Dec 2019 01:45:09 +0000
Message-ID: <75893.rc359652731@nixpkgs.nixlore.dev>
In-Reply-To: <75893.rc359635728@nixpkgs.nixlore.dev>
References: <75893@nixpkgs.nixlore.dev> <75893.rc359635728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75893#discussion_r359652731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -159,22 +159,21 @@ in
> [...]
>            ${setSessionScript}/bin/set-session ${cfg.sessionData.autologinSession}
>          '';
>        };
> 
> +    systemd.tmpfiles.rules = [
> +      "d /run/gdm/.config 0711 gdm gdm -"
> +    ] ++ optionals config.hardware.pulseaudio.enable [
> +      "L+ /run/gdm/.config/pulse - - - - ${pulseConfig}"

Possibly, but from this diff it looks undercomented. pulseConfig is prominently commented above, I'm not sure this was commented before.
