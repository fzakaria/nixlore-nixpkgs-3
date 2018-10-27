From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 15:00:48 +0000
Message-ID: <49270.rc228715721@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.7c67829070db@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.7c67829070db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r228715721
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -55,6 +79,15 @@ in
>    };
>  
>    config = mkIf cfg.agent.enable {
> +    programs.gnupg.agent.pinentryFlavour = mkDefault defaultPinentryFlavour;
> +
> +    systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavour != null) {

this only enables the gpg-agent if `pinentryFlavour` is not null, while we want to consider the enable option for that, and the flavour only for the `--pinentry-program` argument, I guess.
