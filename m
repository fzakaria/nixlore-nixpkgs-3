From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Tue, 05 May 2020 19:31:59 +0000
Message-ID: <86480.rc420355622@nixpkgs.nixlore.dev>
In-Reply-To: <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r420355622
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cfg = config.programs.steam;
> +in {
> +  options.programs.steam = {
> +    enable = mkEnableOption "steam";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    hardware.opengl = { # glXchooseVisual failed https://github.com/NixOS/nixpkgs/issues/47932

the link could use a little bit more context. After reading it I'm still not sure whats the connection here
