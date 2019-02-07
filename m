From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iotop: add module
Date: Thu, 07 Feb 2019 15:15:25 +0000
Message-ID: <51749.rc254724170@nixpkgs.nixlore.dev>
In-Reply-To: <51749.patch.7490e96e38f6@nixpkgs.nixlore.dev>
References: <51749@nixpkgs.nixlore.dev> <51749.patch.7490e96e38f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51749#discussion_r254724170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iotop.nix b/nixos/modules/programs/iotop.nix
> @@ -0,0 +1,18 @@
> [...]
> +let
> +  cfg = config.programs.iotop;
> +in {
> +  options = {
> +    programs.iotop.enable = mkEnableOption "iotop + setcap wrapper";
> +  };
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.iotop ];

`/run/wrappers/bin` is on `$PATH` already, so I don't think this is needed (or even does anything, as the iotop in `$PATH` will override this one)
