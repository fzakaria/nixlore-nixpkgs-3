From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 12:48:30 +0000
Message-ID: <22586.rc100297824@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100297824
X-GitHub-Login: Mic92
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

All instances of `types.enum` I found, use were lowercase. So I think it would be consistent to keep that

```
type = types.listOf (types.enum ["ipv4" "ipv6"]);
```
