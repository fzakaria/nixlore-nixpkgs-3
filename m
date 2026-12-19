From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bootvine: add kmscon.enable; bootvine: 0.2.0 -> 0.5.0
Date: Sat, 19 Dec 2026 11:36:54 +0000
Message-ID: <600978.rc4987614794@nixpkgs.nixlore.dev>
In-Reply-To: <600978.patch.ab4859f0a239@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev> <600978.patch.ab4859f0a239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978#discussion_r4987614794
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219113654.uZ-7a5_f0qLHufeNbC5Feyatu7e_ShQLxFZlSOHpq5Q@z>

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -80,53 +155,93 @@ in
> [...]
> -        unitConfig.DefaultDependencies = false;
> -        serviceConfig = consoleServiceConfig // {
> -          ExecStart = "${bootvineExe} --shutdown ${configArgs}";
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      {
> +        environment = {
> +          systemPackages = [ cfg.package ];

hmm not sure why we would need the package in the environment? wouldn't all systemd files get the full nix store path and use that?
