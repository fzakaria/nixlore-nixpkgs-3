From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sat, 22 Oct 2016 07:44:25 +0000
Message-ID: <18842.rc84572246@nixpkgs.nixlore.dev>
In-Reply-To: <18842.rc84371773@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.rc84371773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r84572246
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,168 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      reloadIfChanged = true;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = "${pkgs.nftables}/bin/nft --file ${cfg.rulesetFile}";
> +        ExecStop = "${pkgs.nftables}/bin/nft flush ruleset";
> +        ExecReload = pkgs.writeScript "nftables-atomic-reload" ''

Okay, that sounds good. But why? Are temporarily files a big deal? Or is it just more clever to do it that way?
