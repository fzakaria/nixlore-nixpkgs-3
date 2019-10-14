From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Mon, 14 Oct 2019 00:00:58 +0000
Message-ID: <71095.rc334304832@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.edea9fed7253@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.edea9fed7253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334304832
X-GitHub-Login: worldofpeace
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
> +        #   flavour = "gnome3";

```suggestion
        #   flavor = "gnome3";
```
