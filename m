From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 28 Mar 2019 22:23:03 +0000
Message-ID: <58464.rc270221574@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r270221574
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,81 @@
> [...]
> +  users.users.nixos = {
> +    createHome = true;
> +    hashedPassword = "$6$7g1GlQ/pgXdnVA$TEBczCVy4cuiHp8vpSeTLjottXDHDtwrUodhU9dGbeLtgE/fCeSvX.D27NstKTLJ2KBUignd5Kn8zdjeWRJTm0";
> +    isNormalUser = true;
> +    extraGroups = [ "wheel" ];
> +  };
> +  security.sudo.enable = true;
> +  security.sudo.wheelNeedsPassword = false;

Not required.
