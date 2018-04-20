From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 20 Apr 2018 16:33:16 +0000
Message-ID: <38667.rc183105411@nixpkgs.nixlore.dev>
In-Reply-To: <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r183105411
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,198 @@
> [...]
> +  options = {
> +    services.stubby = {
> +
> +      enable = mkEnableOption "Stubby DNS resolver";
> +
> +      fallbackProtocols = mkOption {
> +        default = [ "GETDNS_TRANSPORT_TLS" ];
> +        type = types.listOf types.str;

You could use `types.enum [ "GETDNS_TRANSPORT_TLS" "GETDNS_TRANSPORT_TCP" "GETDNS_TRANSPORT_UDP" ]` here
