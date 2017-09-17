From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum service: init
Date: Sun, 17 Sep 2017 09:39:12 +0000
Message-ID: <29476.rc139306181@nixpkgs.nixlore.dev>
In-Reply-To: <29476.patch.16d4877396af@nixpkgs.nixlore.dev>
References: <29476@nixpkgs.nixlore.dev> <29476.patch.16d4877396af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29476#discussion_r139306181
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -0,0 +1,96 @@
> [...]
> +      path = [ pkgs.git ];
> +
> +      preStart = ''
> +        # All of this is safe to be run on an existing repo
> +        mkdir -p ${cfg.stateDir}
> +        git init ${cfg.stateDir}
> +        chmod 755 ${cfg.stateDir}
> +        chown -R gollum:gollum ${cfg.stateDir}

Fixing ownership at startup seems to make allocating a static uid redundant. If a static uid must be used, this is at least a waste of time.
