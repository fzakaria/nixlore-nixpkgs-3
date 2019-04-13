From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 03:42:06 +0000
Message-ID: <59368.rc275103352@nixpkgs.nixlore.dev>
In-Reply-To: <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275103352
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +      bootstrap-nodes = bootstrapNodes;
> +    }
> +  );
> +in {
> +  options.services.tox-node = {
> +    enable = mkEnableOption "Tox Node service";
> +
> +    logType = mkOption {

I'll stress that in no way is this required... but *If* you felt up to the challenge I think this service would be a great candidate for [RFC 42](https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md).

Replacing `logType`, `keysFile`, `udpAddress`, `tcpAddresses`, `tcpConnectionLimit`, `lanDiscovery`, `threads`, and `motd` with a `config` option would be great.
