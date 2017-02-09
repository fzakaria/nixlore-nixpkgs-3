From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 10:57:55 +0000
Message-ID: <22586.rc100280639@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100280639
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +508,22 @@ in
>          '';
>      };
>  
> +    networking.firewall.extraAllowed = mkOption {
> +      type = types.listOf (types.submodule { options = {
> +           source = mkOption { type = types.string; default = ""; example = "example.com"; description = "Source of the packets"; };
> +           protocol = mkOption { type = types.enum ["tcp" "udp" "icmp"]; default = ""; example = "tcp"; description = "Protocol used."; };

What does an empty default do? Note that `""` does not match (or should not match, I didn't test) the valid values in the `enum`. A better type might be `nullOr (listOf (enum ["tcp" "udp" "icmp"]))`, where `null` means any protocol. This also allows specifying multiple protocols (e.g. `["tcp" "udp"]`).
