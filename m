From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:33:22 +0000
Message-ID: <48829.rc227492416@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.4d5f035657d2@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.4d5f035657d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227492416
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17190,7 +17190,9 @@ with pkgs;
>    wlroots = callPackage ../development/libraries/wlroots { };
>    rootston = wlroots.bin;
>    orbment = callPackage ../applications/window-managers/orbment { };
> -  sway = callPackage ../applications/window-managers/sway { };
> +  swayPkgs = callPackage ../applications/window-managers/sway { };
> +
> +  inherit (swayPkgs) sway sway-beta;

Must be updated (sway + sway-beta).
