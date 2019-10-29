From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 19:47:16 +0000
Message-ID: <72060.rc340289446@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340289446
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,129 @@
> [...]
> +        description = ''
> +          Arguments to add to every syncoid command, unless disabled for that
> +          command.
> +        '';
> +      };
> +
> +      commands = mkOption {
> +        type = types.listOf (types.submodule {

I recommend `types.attrsOf` instead of `listOf`, since lists can't be changed after they're defined. By assigning an attribute name to entries this is possible.
