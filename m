From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Mon, 01 Jul 2019 11:16:46 +0000
Message-ID: <63863.rc298994850@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298296398@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298296398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298994850
X-GitHub-Login: aanderse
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

`/var/run` is a symlink to `/run`. I think most distros have adopted that.

You could symlink the configuration file to `/etc` via `environment.etc` and if your user has the proper permissions I believe that would work, or run a patch in the source code to update the socket directory.

I'd also like to mention there is no hard requirement to use `DynamicUser` user here. Just use it when it makes sense to.
