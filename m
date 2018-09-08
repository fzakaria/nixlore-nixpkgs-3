From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Sat, 08 Sep 2018 22:53:03 +0000
Message-ID: <46396.rc216142661@nixpkgs.nixlore.dev>
In-Reply-To: <46396.patch.1c6f3cbf6ef1@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev> <46396.patch.1c6f3cbf6ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396#discussion_r216142661
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
> @@ -41,28 +41,12 @@ in
> [...]
> +    services.xserver.displayManager.slim = {
>        enable = true;
> -      autoLogin = {
> -        enable = true;
> -        user = cfg.user;
> -      };
> +      autoLogin = true;
> +      defaultUser = cfg.user;

Not an issue with this PR but we should standardize the settings so ```autoLogin``` works the same regardless of DM.
