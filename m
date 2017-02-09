From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 14:59:16 +0000
Message-ID: <22586.rc100323964@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100323964
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +510,51 @@ in
> [...]
>  
> +    networking.firewall.extraAllowed = mkOption {
> +      type = types.listOf (types.submodule { options = {
> +           sourceAddress = mkOption {
> +                type = types.nullOr types.string;
> +                default = null;
> +                example = "198.51.100.0";
> +                description = "Source of the packets. According to the iptables manual, DNS host names might be used here, but their use is discouraged (in particular because this delegates the security rule to DNS servers). DNS host names are resolved only when the rule is loaded.";

Could you please wrap all long lines to about 72 characters? Thanks :smile: 

Also this module is using two spaces between sentences (GNU/Emacs/19th Century (American) typist/typewriter convention) would be great if we could keep that consistent :smile:

(I personally wouldn't mind if we would get rid of this, since I assume only a few people (mostly Emacs/Spacemacs users) are used to this, but keeping it would be simpler and less likely to start a rebellion :D)
