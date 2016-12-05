From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add xpra display-manager
Date: Mon, 05 Dec 2016 00:14:28 +0000
Message-ID: <20904.rc90790780@nixpkgs.nixlore.dev>
In-Reply-To: <20904.rc90787031@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev> <20904.rc90787031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904#discussion_r90790780
X-GitHub-Login: offlinehacker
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

Yes
