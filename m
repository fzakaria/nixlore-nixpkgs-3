From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Fri, 16 Nov 2018 00:01:19 +0000
Message-ID: <50382.rc234051974@nixpkgs.nixlore.dev>
In-Reply-To: <50382.rc234009717@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.rc234009717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r234051974
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cfg = config.services.spruned;
> +
> +  cliArgs = "--datadir ${cfg.dataDir} --network bitcoin.${cfg.network} ${cfg.extraArguments}";
> +in
> +{
> +  options = {
> +    services.spruned = {
> +      enable = mkEnableOption "The spruned lightweight Bitcoin pseudonode daemon service";

😅
