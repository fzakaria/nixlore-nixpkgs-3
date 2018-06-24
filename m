From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Salt minion improvements
Date: Sun, 24 Jun 2018 11:14:26 +0000
Message-ID: <41977.rc197636623@nixpkgs.nixlore.dev>
In-Reply-To: <41977.patch.7cafb0f2fb31@nixpkgs.nixlore.dev>
References: <41977@nixpkgs.nixlore.dev> <41977.patch.7cafb0f2fb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41977#discussion_r197636623
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/salt/minion.nix b/nixos/modules/services/admin/salt/minion.nix
> @@ -28,24 +27,33 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> -      path = with pkgs; [
> -        utillinux
> -      ];
> +      path = [
> +        (builtins.dirOf config.security.wrapperDir)
> +      ] ++ config.environment.profiles;

I haven't seen `environment.profiles` being used like this, but it seems like a good solution
