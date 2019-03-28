From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsq: 0.3.5 -> 1.1.0, add nixos/nsq
Date: Thu, 28 Mar 2019 21:43:53 +0000
Message-ID: <57913.rc270211016@nixpkgs.nixlore.dev>
In-Reply-To: <57913.patch.78d8c92ff91b@nixpkgs.nixlore.dev>
References: <57913@nixpkgs.nixlore.dev> <57913.patch.78d8c92ff91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57913#discussion_r270211016
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsq.nix b/nixos/modules/services/networking/nsq.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +  # Generate a systemd service:
> +  mkService = name: configFile: {
> +    description = "${name} NSQ daemon";
> +    wantedBy = [ "multi-user.target" ];
> +    serviceConfig.User = cfg.user;
> +    serviceConfig.Group = cfg.group;
> +    serviceConfig.PermissionsStartOnly = true;

we can drop this, and let systemd handle creation of the state directory.
