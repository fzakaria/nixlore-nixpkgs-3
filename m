From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Wed, 22 May 2019 09:12:18 +0000
Message-ID: <61743.rc286389378@nixpkgs.nixlore.dev>
In-Reply-To: <61743.patch.cfadd988e579@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev> <61743.patch.cfadd988e579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#discussion_r286389378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -301,8 +301,10 @@ in
>  
>      networking.wireguard = {
>  
> +      enable = mkEnableOption "WireGuard";

I'd add `default = cfg.interfaces != {};` here, instead of having the logic inside the `mkIf` of the implementation (and switch on `cfg.enable` there).

Thus, setting `networking.wireguard.enable` to `false` also will disable potentially configured interfaces, which might be intended anyways.
