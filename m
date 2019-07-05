From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Fri, 05 Jul 2019 16:06:11 +0000
Message-ID: <63863.rc300736481@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298296398@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298296398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r300736481
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +      description = "Yggdrasil Network Service";
> +      path = [ cfg.package ];
> +      bindsTo = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        mkdir -p /var/lib/yggdrasil/

Thanks for the symlink suggestion.

I've been unable to get yggdrasil to run using `DynamicUser` or any user other than root, even after experimenting with `capsh` to try to give that user as many of root's capabilities as possible.  So it is still running as root, but with capabilities stripped and many of systemd's sandboxing features applied, including most which are suggested in #20186.
