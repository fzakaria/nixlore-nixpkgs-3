From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Wed, 06 May 2020 14:28:14 +0000
Message-ID: <86480.rc420835920@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc420355622@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc420355622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r420835920
X-GitHub-Login: mkg20001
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

Context being the error messsage gets fixed with the details from the issue, will add more context
