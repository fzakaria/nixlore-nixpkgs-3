From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system wide pulseaudio: allow non-root access
Date: Wed, 29 Nov 2017 07:11:38 +0000
Message-ID: <32044.rc153707074@nixpkgs.nixlore.dev>
In-Reply-To: <32044.patch.045d4a26c69a@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev> <32044.patch.045d4a26c69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044#discussion_r153707074
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -254,24 +254,35 @@ in {
> [...]
> +
>        users.extraGroups.pulse.gid = gid;
>  
>        systemd.services.pulseaudio = {
>          description = "PulseAudio System-Wide Server";
>          wantedBy = [ "sound.target" ];
>          before = [ "sound.target" ];
> -        environment.PULSE_RUNTIME_PATH = stateDir;

Why do you delete this?
