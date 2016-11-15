From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Tue, 15 Nov 2016 13:07:36 +0000
Message-ID: <20128.rc88011609@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87696844@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87696844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r88011609
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
> @@ -0,0 +1,198 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      path = [
> +        pkgs.utillinux # for `logger`
> +        pkgs.bash
> +      ];
> +
> +      environment.HOME = "${cfg.dataDir}";

This is a link to this: https://github.com/NixOS/nixpkgs/pull/20128/files/e01ecee0e519e16978546560bb938563c2ac1483#diff-90c094729a9c0227b3e195fd3466fe77R18 where you store the /var/db file.
