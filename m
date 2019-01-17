From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 00:50:31 +0000
Message-ID: <48637.rc248506027@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248506027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +    environment.pathsToLink = [
> +      # FIXME: modules should link subdirs of `/share` rather than relying on this
> +      "/share"
> +    ];
> +
> +    environment.systemPackages = pkgs.elementary.artwork ++ pkgs.elementary.desktop ++ pkgs.elementary.services ++ cfg.sessionPath
> +      ++ (removePackagesByName pkgs.elementary.apps config.environment.elementary.excludePackages)

https://github.com/NixOS/nixpkgs/pull/54124
