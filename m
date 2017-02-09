From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 11:12:15 +0000
Message-ID: <22586.rc100283025@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100281232@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100281232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100283025
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +508,22 @@ in
> [...]
> +           source = mkOption { type = types.string; default = ""; example = "example.com"; description = "Source of the packets"; };
> +           protocol = mkOption { type = types.enum ["tcp" "udp" "icmp"]; default = ""; example = "tcp"; description = "Protocol used."; };
> +           dport = mkOption { type = types.int; default = 0; example = 22; description = "Destination port of the packet."; };
> +           useIPv4 = mkOption { type = types.bool; default = true; description = "Use the IPv4 address of this host."; };
> +           useIPv6 = mkOption { type = types.bool; default = true; description = "Use the IPv6 address of this host."; };
> +      };});
> +      default = [];
> +      example = [ { source = "example.com"; protocol = "tcp"; dport = 22; } ];

I had not realized that, but this felt wrong indeed.

The reason for the `useIPv4` and `useIPv6` is that the iptables rules introduced by this pull request might match addresses specified in either IPv4 or IPv6.

Since some hosts don't have an IPv6 yet, or don't have an IPv4 anymore, we need a way to tell whether to call iptables or ip6tables.
