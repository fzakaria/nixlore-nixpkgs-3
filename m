From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: substitute iptables for compat under nftables
Date: Sat, 18 Apr 2020 15:44:18 +0000
Message-ID: <85462.rc410714073@nixpkgs.nixlore.dev>
In-Reply-To: <85462.rc410712705@nixpkgs.nixlore.dev>
References: <85462@nixpkgs.nixlore.dev> <85462.rc410712705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85462#discussion_r410714073
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -267,13 +267,14 @@ in
>        networking.firewall = mkIf config.networking.firewall.enable {
>          extraCommands = setupNat;
>          extraStopCommands = flushNat;
> +        package = mkDefault pkgs.iptables-nftables-compat;

Sorry, apparently I'm not fully awake yet... Thanks, updated :')
