From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum service: init
Date: Sun, 17 Sep 2017 11:02:59 +0000
Message-ID: <29476.rc139307698@nixpkgs.nixlore.dev>
In-Reply-To: <29476.rc139306181@nixpkgs.nixlore.dev>
References: <29476@nixpkgs.nixlore.dev> <29476.rc139306181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29476#discussion_r139307698
X-GitHub-Login: erictapen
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

Now I think I got what you said. I removed the static UID/GID. That generic userName/groupName feature i mentioned will be added later, as I don't see immediate need for it.
