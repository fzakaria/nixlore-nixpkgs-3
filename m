From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 12:44:15 +0000
Message-ID: <22586.rc100297139@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100297139
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -179,17 +179,19 @@ let
> [...]
> -        + (if (allowed.dport != 0) then (" --dport " + toString allowed.dport) else "")
> -        + " -j nixos-fw-accept\n"
> -      ) else "") cfg.extraAllowed
> +        concatMapStrings (addressFamily:
> +        concatMapStrings (protocol:
> +          (if addressFamily == "IPv4" then "iptables -A nixos-fw "
> +           else "ip6tables -A nixos-fw ")
> +          + (if allowed.sourceAddress != null then (" --source " + allowed.sourceAddress) else "")

Using `lib.optionalString` to conditionally interpolate is best practice in nixpkgs.
