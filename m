From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DNSChain: fix broken package and improve service
Date: Mon, 23 Jan 2017 10:40:39 +0000
Message-ID: <22041.rc97291343@nixpkgs.nixlore.dev>
In-Reply-To: <22041.patch.8c14cdfda45d@nixpkgs.nixlore.dev>
References: <22041@nixpkgs.nixlore.dev> <22041.patch.8c14cdfda45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22041#discussion_r97291343
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnschain.nix b/nixos/modules/services/networking/dnschain.nix
> @@ -32,77 +40,139 @@ in
> [...]
> +      enable = mkEnableOption ''
> +        DNSChain, a blockchain based DNS + HTTP server.
> +        To resolve .bit domains set <literal>services.namecoind.enable = true;</literal>
> +        and an RPC username/password.
> +      '';
> +
> +      dns.address = mkOption {
> +        type = types.string;

Probably should be `types.str` unless you want the peculiar merge semantics of `string`
