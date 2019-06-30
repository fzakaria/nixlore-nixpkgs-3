From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Sun, 30 Jun 2019 14:30:40 +0000
Message-ID: <63863.rc298836982@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298296398@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298296398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298836982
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

I think so and I'm working on trying it out.  One snag which I have run into is that the admin utility `yggdrasilctl` has a hardcoded expectation to either find its configuration file in `/etc/yggdrasil.conf` or a unix socket at `/var/run/yggdrasil.sock` and it looks like `DynamicUser` only lets services have write access to subdirectories of `/etc` and `/run`.  Is that correct?  If so I will have to patch `yggdrasilctl` to change its default filenames.
