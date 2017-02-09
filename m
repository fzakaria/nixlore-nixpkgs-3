From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 15:00:34 +0000
Message-ID: <22586.rc100324256@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100324256
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +510,51 @@ in
> [...]
> +                default = null;
> +                example = "198.51.100.0";
> +                description = "Destination of the packets. Same comment as for the `sourceAddress` parameter.";
> +           };
> +           protocols = mkOption {
> +                type = types.nullOr (types.listOf (types.enum ["tcp" "udp" "icmp"]));
> +                default = null;
> +                example = ["tcp"];

`example = [ "tcp" ];` would be consistent with the rest of the module (this applies to e.g. `[ "tcp" "udp" "icmp" ]` as well).
