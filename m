From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: add module
Date: Sat, 15 Apr 2017 13:12:03 +0000
Message-ID: <24928.rc111664859@nixpkgs.nixlore.dev>
In-Reply-To: <24928.patch.b9d9083322ad@nixpkgs.nixlore.dev>
References: <24928@nixpkgs.nixlore.dev> <24928.patch.b9d9083322ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24928#discussion_r111664859
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/powertop.nix b/nixos/modules/tasks/powertop.nix
> @@ -0,0 +1,27 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.powerManagment.powertop;
> +in {
> +  ###### interface
> +
> +  options.powerManagment.powertop.enable = mkEnableOption "Enable powertop auto tuning on startup";

This will read "Whether to enable Enable powertop auto tuning on startup." in the documentation.
