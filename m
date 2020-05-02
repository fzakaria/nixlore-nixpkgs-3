From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Sat, 02 May 2020 09:01:43 +0000
Message-ID: <86480.rc418933855@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc418900430@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc418900430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r418933855
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -0,0 +1,28 @@
> [...]
> +  config = mkIf cfg.enable {
> +    hardware.opengl = { # glXchooseVisual failed https://github.com/NixOS/nixpkgs/issues/47932
> +      enable = true;
> +      driSupport32Bit = true;
> +    };
> +
> +    # optionally enable 32bit pulseaudio support if pulseaudio is enabled
> +    hardware.pulseaudio.support32Bit = true;

I don't see any. Some people insist on ALSA, that might be the only one I can think of.
