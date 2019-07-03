From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Wed, 03 Jul 2019 02:00:46 +0000
Message-ID: <64112.rc299750490@nixpkgs.nixlore.dev>
In-Reply-To: <64112.patch.16c394fe0f46@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.patch.16c394fe0f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299750490
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,74 @@ in {
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
>  
> -    systemd.tmpfiles.rules = [ "d '${configDir}' 0770 deluge deluge" ]
> +    # Provide a default set of `extraPackages`.
> +    services.deluge.extraPackages = with pkgs; [ unzip gnutar xz p7zip bzip2 ];

I was worried about how much these would increase the closure size of the deluge service, but turns out it's insignificant, these add a mere 1.8% / 6.5MB
