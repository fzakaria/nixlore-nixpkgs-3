From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: substitute iptables for compat under nftables
Date: Sat, 18 Apr 2020 15:32:14 +0000
Message-ID: <85462.rc410712705@nixpkgs.nixlore.dev>
In-Reply-To: <85462.patch.ebcbea5567c8@nixpkgs.nixlore.dev>
References: <85462@nixpkgs.nixlore.dev> <85462.patch.ebcbea5567c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85462#discussion_r410712705
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -267,13 +267,14 @@ in
>        networking.firewall = mkIf config.networking.firewall.enable {
>          extraCommands = setupNat;
>          extraStopCommands = flushNat;
> +        package = mkDefault pkgs.iptables-nftables-compat;

This should be somewhere around [here](https://github.com/NixOS/nixpkgs/blob/fec543436d4d35dacde01a9e8b69a2781841f901/nixos/modules/services/networking/nftables.nix#L105) or else it will break users configurations.
