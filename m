From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum service: init
Date: Sun, 17 Sep 2017 10:34:10 +0000
Message-ID: <29476.rc139307210@nixpkgs.nixlore.dev>
In-Reply-To: <29476.rc139306181@nixpkgs.nixlore.dev>
References: <29476@nixpkgs.nixlore.dev> <29476.rc139306181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29476#discussion_r139307210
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

With fixing the ownership, I expect a static uid is unnecessary. If updating the ownership is very expensive, however, perhaps stick with only static uid. Then again, I don't really know the software so I'll leave that to your judgement.
