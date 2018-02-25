From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndppd module: init
Date: Sun, 25 Feb 2018 11:18:59 +0000
Message-ID: <35533.rc170449656@nixpkgs.nixlore.dev>
In-Reply-To: <35533.patch.d3422ed3ab99@nixpkgs.nixlore.dev>
References: <35533@nixpkgs.nixlore.dev> <35533.patch.d3422ed3ab99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35533#discussion_r170449656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +in {
> +  options = {
> +    services.ndppd = {
> +      enable = mkEnableOption "daemon that proxies NDP (Neighbor Discovery Protocol) messages between interfaces";
> +      interface = mkOption {
> +        type = types.string;
> +        default = "eth1";

Shouldn't be this better an example?
