From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 16 May 2020 20:17:57 +0000
Message-ID: <87973.rc426187435@nixpkgs.nixlore.dev>
In-Reply-To: <87973.patch.e6048fe7ddf6@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev> <87973.patch.e6048fe7ddf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#discussion_r426187435
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -33,31 +50,176 @@ let
> [...]
> +        { name, file, master, slaves, masters, extraConfig }:
> +        # TODO: there has to be a better way:
> +        # generate zone-file if file is an attrset, else use file
> +        # checks if the attrs isn't a derivation incase something like pkgs.writeText was assigned to the file.
> +          ''
> +            zone "${name}" {
> +              type ${if master then "master" else "slave"};
> +              file "${if (builtins.isAttrs file) && !(isDerivation file) then zoneFile { inherit name; opts = file; } else file}";

Is there a better way to solve this?

`file` was previously untyped, thus `str`, `path`, or `derivation` (which result in a path) was accepted (maybe even more types?)
Now `file` should allow the previous types OR the new submodule, what's the best way to check which one it is?
