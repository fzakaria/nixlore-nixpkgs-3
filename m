From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use systemd tmpfiles instead of preStart
Date: Thu, 19 Dec 2019 00:27:48 +0000
Message-ID: <75893.rc359635728@nixpkgs.nixlore.dev>
In-Reply-To: <75893.patch.15a9c80c056b@nixpkgs.nixlore.dev>
References: <75893@nixpkgs.nixlore.dev> <75893.patch.15a9c80c056b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75893#discussion_r359635728
X-GitHub-Login: jtojnar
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

Could we add a comment why is this needed?
