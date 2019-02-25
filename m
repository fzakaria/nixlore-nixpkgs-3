From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: implement support for `Match` groups
Date: Mon, 25 Feb 2019 15:14:08 +0000
Message-ID: <56345.rc259869767@nixpkgs.nixlore.dev>
In-Reply-To: <56345.patch.7b1261cee56c@nixpkgs.nixlore.dev>
References: <56345@nixpkgs.nixlore.dev> <56345.patch.7b1261cee56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56345#discussion_r259869767
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -145,6 +207,52 @@ in
> [...]
> +                Configure matches for openssh.
> +              '';
> +
> +              apply = x: concatStringsSep " " (mapAttrsToList (match: type: "${type} ${match}") x);
> +            };
> +
> +            config = mkOption {
> +              type = types.submodule ({ options = generalOptions; });

We probably want to merge the values here with the configs from `services.openssh`. So if somebody sets `services.openssh.permitRootLogin` to `no`, each `Match` group should also have `permitRootLogin` set to `no`.

But I'll wait for some reviews from other folks, before spending more time on this :)
