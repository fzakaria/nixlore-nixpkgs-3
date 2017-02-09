From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 13:17:39 +0000
Message-ID: <22586.rc100302635@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100298193@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100298193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100302635
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -510,14 +512,43 @@ in
> [...]
> +           destAddress = mkOption {
> +                type = types.nullOr types.string;
> +                default = null;
> +                example = "198.51.100.0";
> +                description = "Destination of the packets. Same comment as for the `sourceAddress` parameter.";
> +           };
> +           protocols = mkOption {
> +                type = types.nullOr (types.listOf (types.enum ["tcp" "udp" "icmp"]));

I agree that adding udplite, icmp, esp, ah, sctp seems like a good idea. According to the same manpage, "all" is implied when this option is omitted, and this is already implemented (besides, "all" doesn't really have the same "type" as other protocols, this might be confusing, what should happen if I say ["tcp" "all"]?).

I'm not sure about including things from /etc/protocols, how is that file generated on nixos? I guess root is able to change manually, right?
Then how does this not breaks referential transparency?
