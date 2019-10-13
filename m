From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 21:53:56 +0000
Message-ID: <71095.rc334298817@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334298282@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334298282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334298817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -120,7 +120,11 @@ in
>          # Some programs need SUID wrappers, can be configured further or are
>          # started in user sessions.
>          # programs.mtr.enable = true;
> -        # programs.gnupg.agent = { enable = true; enableSSHSupport = true; };
> +        # programs.gnupg.agent = {
> +        #   enable = true;
> +        #   enableSSHSupport = true;
> +        #   flavour = "gtk2";

done.
