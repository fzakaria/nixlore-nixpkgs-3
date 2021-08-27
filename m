From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 27 Aug 2021 21:45:49 +0000
Message-ID: <66415.rc697735117@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc696581152@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc696581152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697735117
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -0,0 +1,154 @@
> [...]
> +        ExecStart = "${pkgs.deliantra-server}/bin/deliantra-server";
> +        Restart = "always";
> +        User = "deliantra";
> +        WorkingDirectory = cfg.runtimeDir;
> +      };
> +
> +      preStart = ''
> +        if [ ! -e ${cfg.runtimeDir}/bookarch ]; then

Same answer as above.
