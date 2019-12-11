From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 15:47:53 +0000
Message-ID: <53843.rc356675372@nixpkgs.nixlore.dev>
In-Reply-To: <53843.rc356653686@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.rc356653686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356675372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -297,18 +250,50 @@ in
> [...]
> +          desktops = installedSessions;
> +          sessionNames = concatMap (p: p.providedSessions) cfg.displayManager.sessionPackages;
> +          # We do not want to force users to set defaultSession when they have only single DE.
> +          autologinSession =
> +            if cfg.displayManager.defaultSession != null then
> +              cfg.displayManager.defaultSession
> +            else if cfg.displayManager.sessionData.sessionNames != [] then
> +              head installedSessions

Nope, GitHub web UI still does not allow me to commit suggestions, even though I can push to the branch:

> You do not have permission to push to this repository
