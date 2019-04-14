From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sun, 14 Apr 2019 17:51:11 +0000
Message-ID: <59368.rc275167217@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275081671@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275081671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275167217
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +with lib;
> +
> +let
> +  pkg = pkgs.tox-node;
> +  cfg = config.services.tox-node;
> +  homeDir = "/var/lib/tox-node";
> +
> +  bootstrapNodes = [

A compromise is a separate helper that writes the upstream bootstrap list to a file that can be `readFile`'d.

fwiw, per the tox-node readme the list can be recovered by

```sh
curl 'https://nodes.tox.chat/json' -s | jq -r '.nodes[] | .public_key + " " + .ipv4 + ":" + (.port | tostring)' | \
while read pk addr; do echo "  - pk: $pk"; echo "    addr: $addr"; done
```
