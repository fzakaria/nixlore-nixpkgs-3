From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Fri, 12 Apr 2019 19:20:04 +0000
Message-ID: <59368.rc275033742@nixpkgs.nixlore.dev>
In-Reply-To: <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275033742
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,152 @@
> [...]
> +  );
> +in {
> +  options.services.tox-node = {
> +    enable = mkEnableOption "Tox Node service";
> +
> +    logType = mkOption {
> +      type = types.string;
> +      default = "Stderr";

It's a little unclear what values are acceptable here. If it's a fixed set, consider `types.enum`.
