From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipv6 privacy extensions
Date: Fri, 06 Sep 2019 21:00:53 +0000
Message-ID: <62835.rc321908642@nixpkgs.nixlore.dev>
In-Reply-To: <62835.patch.1738283e6e53@nixpkgs.nixlore.dev>
References: <62835@nixpkgs.nixlore.dev> <62835.patch.1738283e6e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62835#discussion_r321908642
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1087,7 +1087,24 @@ in
> [...]
> +        '';
> +      })
> +      (pkgs.writeTextFile rec {
> +        name = "ipv6-privacy-extensions.rules";
> +        destination = "/etc/udev/rules.d/99-${name}";
> +        text = concatMapStrings (i: ''
> +          # enable IPv6 privacy addresses but prefer EUI-64 addresses for ${i.name}
> +          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.procps}/bin/sysctl net.ipv6.conf.${i.name}.use_tempaddr=1"

Maybe by writing to `/proc/sys/net/ipv6/conf/%k/use_tempaddr` instead of using sysctl…
