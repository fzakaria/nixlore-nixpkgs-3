From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add xpra display-manager
Date: Sun, 04 Dec 2016 21:50:20 +0000
Message-ID: <20904.rc90787031@nixpkgs.nixlore.dev>
In-Reply-To: <20904.patch.b72f8ccc5cb8@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev> <20904.patch.b72f8ccc5cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904#discussion_r90787031
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
> @@ -0,0 +1,249 @@
> [...]
> +    '';
> +
> +    services.xserver.displayManager.job = {
> +      logsXsession = true;
> +
> +      execCmd = ''
> +        ${optionalString (cfg.pulseaudio)
> +          "export PULSE_COOKIE=/var/run/pulse/.config/pulse/cookie"}

Is this intended to be in sync with `environment.variables.PULSE_COOKIE` set above?
