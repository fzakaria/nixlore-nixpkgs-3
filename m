From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Sat, 02 May 2020 05:06:00 +0000
Message-ID: <86480.rc418900430@nixpkgs.nixlore.dev>
In-Reply-To: <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r418900430
X-GitHub-Login: Atemu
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

```suggestion
    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
```

Most people will probably have it enabled anyways if they use steam but this would be more consistent
