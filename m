From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 13:05:34 +0000
Message-ID: <22586.rc100300567@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100297824@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100297824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100300567
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -510,14 +512,43 @@ in
> [...]
> +           dport = mkOption {
> +                type = types.nullOr types.string;
> +                default = null;
> +                example = "22";
> +                description = "Destination port of the packet. This might be either an integer port number, or the name of a protocol, such as \"http\" or \"ssh\".";
> +           };
> +           addressFamily = mkOption {
> +                type = types.listOf (types.enum ["IPv4" "IPv6"]);

Done, thanks.
